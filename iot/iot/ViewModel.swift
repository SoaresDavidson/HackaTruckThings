//
//  ViewModel.swift
//  iot
//
//  Created by Turma02-10 on 15/06/26.
//

import Combine
import Foundation

class SensorViewModel: ObservableObject {
    @Published var umidade = 0
    @Published var tempo:Int = 0
    private var webSocketTask: URLSessionWebSocketTask?
    
    func conectar(){
        let url = URL(string: "ws://192.168.128.106:81")!
        webSocketTask = URLSession.shared.webSocketTask(with: url)
        
        webSocketTask?.resume()
        
        receber()
    }
    
    func receber() {

        webSocketTask?.receive { [weak self] result in

            switch result {

            case .success(let message):

                switch message {

                case .string(let texto):

                    if let data = texto.data(using: .utf8),
                       let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any] {

                        DispatchQueue.main.async {
                            self?.umidade = json["umidade"] as? Int ?? 0
                        }
                    }

                default:
                    break
                }

            case .failure(let erro):
                print(erro)
            }
            self!.tempo += 10
            self?.receber()
            
        }
    }
}
