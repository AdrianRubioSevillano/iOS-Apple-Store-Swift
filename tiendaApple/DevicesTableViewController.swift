//
//  DevicesTableViewController.swift
//  tiendaApple
//
//  Created by Administrador on 26/5/25.
//

import UIKit

class DevicesTableViewController: UITableViewController {
    
    var devices: [Devices] = []
    var category: String?

    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = category
        
        switch category{
        case "iPhone":
            devices = [
                Devices(nameDevices: "iPhone 16", priceDevices: "Desde 39,96 €/mes o 959 €", imageDevices: UIImage(named: "16")!, descriptionDevices: "El iPhone 16 representa la evolución definitiva del smartphone, con un diseño renovado y potenciado por el chip A18 Bionic, el más avanzado de Apple hasta la fecha. Su pantalla Super Retina XDR de 6,1 pulgadas ofrece colores vibrantes, negros profundos y un brillo de hasta 2000 nits, ideal para usar bajo la luz solar directa. Este modelo incorpora una cámara principal de 48 MP que permite capturar fotos con un nivel de detalle impresionante, y un nuevo sistema de estabilización óptica para vídeos aún más fluidos. Cuenta con un sistema de reconocimiento facial Face ID más rápido y eficiente, conectividad 5G mejorada, y una batería que ofrece hasta 20 horas de reproducción de vídeo. Su estructura de aluminio reciclado y cristal cerámico lo hacen resistente y sostenible. Disponible en múltiples colores, el iPhone 16 es perfecto para quienes buscan rendimiento, diseño y sostenibilidad."),
               Devices(nameDevices: "iPhone 16 Pro", priceDevices: "Desde 50,79 €/mes o 1.219 €", imageDevices: UIImage(named: "16pro")!, descriptionDevices:"El iPhone 16 Pro lleva la experiencia móvil a otro nivel. Su cuerpo de titanio y bordes planos albergan una pantalla ProMotion de 120 Hz, ideal para una experiencia visual ultrafluida. El chip A18 Pro proporciona potencia sin precedentes, ideal para profesionales y gamers. El sistema de triple cámara incluye un teleobjetivo mejorado con zoom óptico de hasta 6x y un escáner LiDAR para capturas nocturnas y efectos de profundidad más realistas. Compatible con grabación de vídeo en ProRes y Dolby Vision. Además, ofrece conectividad USB-C, batería de larga duración y mejoras en la refrigeración interna. Un dispositivo diseñado para quienes lo quieren todo."),
                Devices(nameDevices: "iPhone 16e", priceDevices: "Desde 29,54 €/mes o 709 €", imageDevices: UIImage(named: "16e")!, descriptionDevices:"El iPhone 16e es la versión más accesible de la nueva generación, manteniendo un rendimiento excelente a un precio competitivo. Su diseño compacto y ligero lo hace perfecto para el uso diario. Integra el chip A17 Bionic, ideal para tareas multitarea, juegos y fotografía. La pantalla Liquid Retina de 6,1 pulgadas ofrece colores vivos y gran nitidez. Incorpora una única cámara trasera de 12 MP con Deep Fusion y Modo Retrato. Ideal para quienes buscan potencia, calidad y durabilidad sin complicaciones."),
                
                Devices(nameDevices: "iPhone 15", priceDevices: "Desde 35,79 €/mes o 859 €", imageDevices: UIImage(named: "15")!, descriptionDevices:"El iPhone 15 destaca por su equilibrio entre rendimiento y diseño. Cuenta con el chip A16 Bionic, heredado de los modelos Pro, que proporciona un rendimiento fluido y eficiente. Su pantalla Super Retina XDR ofrece imágenes brillantes y nítidas, perfecta para ver contenido multimedia. Incluye una cámara de 48 MP que permite realizar retratos avanzados y capturas con un detalle excepcional. Gracias a iOS 17, el dispositivo ofrece nuevas funciones de personalización, privacidad y conectividad. Además, la Dynamic Island mejora la experiencia de usuario al mostrar notificaciones y actividades en tiempo real."),
                Devices(nameDevices: "iPhone 15 Pro", priceDevices: "Desde 41,46 €/mes o 995,00 €", imageDevices: UIImage(named: "15pro")!, descriptionDevices:"Diseñado con titanio aeroespacial, el iPhone 15 Pro es más ligero y resistente que nunca. Su chip A17 Pro es el primero de la industria fabricado en 3 nanómetros, ofreciendo gráficos de consola y un rendimiento térmico optimizado. El sistema de cámaras Pro incluye un sensor principal de 48 MP, ultra gran angular y un teleobjetivo con zoom óptico 5x exclusivo del modelo Pro Max. Permite grabación en ProRes y captura en formatos RAW para fotógrafos avanzados. La conexión USB-C con transferencia de datos a 10 Gbps y el botón de acción personalizable lo convierten en el iPhone más profesional hasta la fecha."),
                
                Devices(nameDevices: "iPhone 14", priceDevices: "Desde 24,96 €/mes o 599,00 €", imageDevices: UIImage(named: "14")!, descriptionDevices:"El iPhone 14 mantiene el diseño elegante con mejoras internas que optimizan la experiencia del usuario. Incorpora el chip A15 Bionic con GPU de 5 núcleos, lo que le da un rendimiento fluido y eficiente. El sistema de cámara dual cuenta con una lente principal mejorada que capta más luz, permitiendo fotos nítidas incluso de noche. La batería tiene una duración superior a su predecesor, y nuevas funciones de seguridad como la detección de accidentes y llamadas de emergencia vía satélite ofrecen tranquilidad en cualquier situación."),
                Devices(nameDevices: "iPhone 14 Pro", priceDevices: "Desde 38,01 €/mes o 912,17 €", imageDevices: UIImage(named: "14pro")!, descriptionDevices:"Este modelo combina innovación y rendimiento. Su pantalla Super Retina XDR con Always-On Display y ProMotion ofrece una experiencia visual única. La Dynamic Island cambia por completo la interacción con notificaciones y actividades. El chip A16 Bionic proporciona gran eficiencia energética y potencia. El nuevo sensor de cámara principal de 48 MP permite capturar fotos con calidad profesional. Perfecto para quienes quieren lo último en tecnología sin compromisos."),
                
                Devices(nameDevices: "iPhone 13", priceDevices: "Desde 20,58 €/mes o 493,99 €", imageDevices: UIImage(named: "13")!, descriptionDevices:"Con su diseño resistente de aluminio y pantalla OLED de 6,1 pulgadas, el iPhone 13 sigue siendo una excelente opción. Incluye el chip A15 Bionic, ideal para juegos y edición de video. Su cámara dual de 12 MP cuenta con estabilización óptica y Modo Cinemático, lo que permite grabar vídeos con enfoque dinámico. Su batería mejorada ofrece hasta 2,5 horas más de autonomía comparado con el iPhone 12."),
                Devices(nameDevices: "iPhone 13 Pro", priceDevices: "Desde 36,03 €/mes o 864,87 €", imageDevices: UIImage(named: "13pro")!, descriptionDevices:"El iPhone 13 Pro introduce la tecnología ProMotion con tasas de refresco de hasta 120 Hz, lo que hace que todo se vea más fluido. Con el chip A15 Bionic con GPU de 5 núcleos, este modelo destaca en rendimiento gráfico. La triple cámara con escáner LiDAR ofrece fotografía avanzada con Modo Noche en todas las lentes. Ideal para creadores de contenido y profesionales."),
                
                Devices(nameDevices: "iPhone 12", priceDevices: "Desde 19,54 €/mes o 469,00 €", imageDevices: UIImage(named: "12")!, descriptionDevices:"El iPhone 12 fue pionero en traer 5G a la gama. Tiene un diseño con bordes planos, pantalla OLED de 6,1 pulgadas y chip A14 Bionic. Su cámara dual ofrece excelentes resultados en foto y video, con soporte para grabación en Dolby Vision. Su cuerpo de aluminio y Ceramic Shield lo hacen resistente y duradero."),
                Devices(nameDevices: "iPhone 12 Pro", priceDevices: "Desde 25,89 €/mes o 621,49 €", imageDevices: UIImage(named: "12pro")!, descriptionDevices:"Una versión más avanzada del iPhone 12 con cuerpo de acero inoxidable, triple cámara y escáner LiDAR. Incorpora el chip A14 Bionic y pantalla Super Retina XDR de alta precisión. Es perfecto para fotografía avanzada, vídeo en HDR y tareas exigentes gracias a sus 6 GB de RAM."),
                
                Devices(nameDevices: "iPhone 11", priceDevices: "Desde 19,31 €/mes o 463,48 €", imageDevices: UIImage(named: "11")!, descriptionDevices: "Un clásico moderno. Con pantalla Liquid Retina de 6,1 pulgadas, el iPhone 11 ofrece gran rendimiento gracias al chip A13 Bionic. Su cámara dual con ultra gran angular permite capturas creativas y Modo Noche. Con resistencia al agua y gran autonomía, sigue siendo una opción confiable."),
                Devices(nameDevices: "iPhone 11 Pro", priceDevices: "Desde 22,93 €/mes o 550,49 €", imageDevices: UIImage(named: "11pro")!, descriptionDevices: "Con una pantalla Super Retina XDR, triple cámara y chip A13 Bionic, el iPhone 11 Pro es ideal para usuarios exigentes. Su batería de larga duración, diseño compacto y materiales premium lo convierten en un dispositivo potente y elegante.")
            ]
        case "Mac":
            devices = [
                Devices(nameDevices: "MacBook Air", priceDevices: "Desde 54,12 €/mes o 1.299 €", imageDevices: UIImage(named: "air")!, descriptionDevices:"El MacBook Air es el portátil más ligero de Apple, ideal para estudiantes y profesionales que valoran la portabilidad sin renunciar al rendimiento. Equipa el chip Apple M2, que ofrece una combinación perfecta de potencia y eficiencia. Su pantalla Liquid Retina de 13,6 pulgadas proporciona colores vibrantes y gran nitidez. Con una autonomía de hasta 18 horas, teclado Magic Keyboard retroiluminado y Touch ID integrado, este dispositivo es perfecto para trabajar o estudiar durante todo el día. Además, incluye un sistema de altavoces con audio espacial y una cámara FaceTime HD de 1080p."),
                Devices(nameDevices: "MacBook Pro", priceDevices: "Desde 84,54 €/mes o 2.029 €", imageDevices: UIImage(named: "pro")!, descriptionDevices:"El MacBook Pro está diseñado para usuarios profesionales que necesitan la máxima potencia. Disponible con chips M3 Pro y M3 Max, es capaz de ejecutar flujos de trabajo exigentes como edición de vídeo en 8K, modelado 3D y desarrollo de software avanzado. La pantalla Liquid Retina XDR es ideal para creadores de contenido, con un brillo extremo y fidelidad de color impresionante. Ofrece hasta 22 horas de autonomía, múltiples puertos (HDMI, lector SD, USB-C/Thunderbolt 4) y un sistema de refrigeración avanzada. Es la herramienta definitiva para la productividad creativa."),
                Devices(nameDevices: "iMac", priceDevices: "Desde 67,46 €/mes o 1.619 €", imageDevices: UIImage(named: "i")!, descriptionDevices:"El iMac combina potencia, diseño y color en un solo dispositivo todo-en-uno. Con el chip M3, ofrece un rendimiento fluido y silencioso para tareas como diseño gráfico, edición de vídeo o navegación intensiva. Su pantalla Retina 4.5K de 24 pulgadas muestra imágenes con claridad espectacular. Incluye cámara FaceTime HD de 1080p, seis altavoces con audio espacial y micrófonos de calidad de estudio. Disponible en varios colores, aporta personalidad y elegancia a cualquier escritorio."),
                Devices(nameDevices: "Mac mini", priceDevices: "Desde 19,79 €/mes o 475 €", imageDevices: UIImage(named: "mini")!, descriptionDevices:"El Mac mini con chip M2 o M2 Pro ofrece un rendimiento increíble en un diseño compacto. Ideal para configuraciones de escritorio personalizadas, ofrece una gran potencia para programación, edición de fotos y más. Soporta hasta dos pantallas externas, incluye múltiples puertos (HDMI, USB-C, Ethernet, etc.) y ofrece un rendimiento térmico excepcional. Es una opción versátil para quienes buscan potencia a buen precio."),
                Devices(nameDevices: "Mac Studio", priceDevices: "Desde 112,46 €/mes o 2.699 €", imageDevices: UIImage(named: "studio")!, descriptionDevices:"El Mac Studio está dirigido a profesionales creativos de alto nivel. Con chips M2 Max o M2 Ultra, ofrece capacidades gráficas avanzadas, codificación y renderizado ultrarrápido. Admite hasta 192 GB de memoria unificada, con conectividad de alto rendimiento y soporte para múltiples pantallas 6K. Ideal para estudios de cine, diseño 3D, producción musical o IA. Su sistema térmico permite mantener la potencia sin sacrificar la eficiencia ni el silencio."),
                Devices(nameDevices: "Mac Pro", priceDevices: "Desde 349,96 €/mes o 8.399 €", imageDevices: UIImage(named: "Macpro")!, descriptionDevices:"El Mac Pro con Apple Silicon es el ordenador de sobremesa más potente de Apple. Diseñado para flujos de trabajo extremos, combina el chip M2 Ultra con una arquitectura modular que permite ampliar almacenamiento, memoria y GPU. Ofrece un rendimiento sin precedentes en edición de vídeo, simulaciones científicas y gráficos en tiempo real. Su diseño torre permite una refrigeración avanzada y máxima conectividad, convirtiéndolo en el equipo definitivo para estudios profesionales.")
            ]
       case "iPad":
            devices = [
                Devices(nameDevices: "iPad", priceDevices: "Desde 16,63 €/mes o 399 €", imageDevices: UIImage(named: "ipad")!, descriptionDevices:"El iPad base es versátil, accesible y más potente que nunca. Cuenta con un chip A14 Bionic, ideal para multitarea, juegos y edición básica. Su pantalla Liquid Retina de 10,9 pulgadas ofrece colores vibrantes y una experiencia visual envolvente. Compatible con Apple Pencil (1ª gen) y Magic Keyboard Folio, es perfecto para estudiantes y familias. Su diseño moderno con bordes planos y USB-C lo hace más práctico y actual."),
                Devices(nameDevices: "iPad Air M3 13\"", priceDevices: "Desde 39,54 €/mes o 949 €", imageDevices: UIImage(named: "air2025")!, descriptionDevices:"La nueva iPad Air de 13 pulgadas con chip M3 ofrece potencia profesional en un cuerpo ligero. Ideal para creativos, combina una gran pantalla Liquid Retina con soporte para Apple Pencil Pro y Magic Keyboard. Con cámara frontal en posición horizontal, Touch ID y autonomía de todo el día, es la herramienta perfecta para diseño, videollamadas y trabajo remoto con alto rendimiento gráfico."),
                Devices(nameDevices: "iPad Air M2 11\"", priceDevices: "Desde 27,46 €/mes o 659 €", imageDevices: UIImage(named: "air2024")!, descriptionDevices:"Esta iPad Air ofrece un rendimiento impresionante gracias al chip M2. Su pantalla de 11 pulgadas es ideal para tareas creativas y multitarea. Soporta Apple Pencil 2 y Magic Keyboard, lo que la convierte en una excelente alternativa al ordenador portátil. Tiene conectividad USB-C, cámaras avanzadas y un diseño delgado, perfecto para profesionales y estudiantes."),
                Devices(nameDevices: "iPad Air", priceDevices: "Desde 27,46 €/mes o 659 €", imageDevices: UIImage(named: "ipadair")!, descriptionDevices:"Equipada con el chip M1, esta iPad Air combina potencia y portabilidad. Su pantalla de 10,9y compatibilidad con accesorios avanzados la convierten en una opción ideal para tareas creativas. Con cámaras de alta calidad y conectividad 5G, es una herramienta completa para trabajar, estudiar y crear."),
                Devices(nameDevices: "iPad mini", priceDevices: "Desde 24,96 €/mes o 599 €", imageDevices: UIImage(named: "ipadmini")!, descriptionDevices:"Compacta y potente, el iPad mini es perfecta para quienes buscan una tablet pequeña con grandes capacidades. Incorpora el chip A15 Bionic, pantalla de 8,3 pulgadas, Touch ID en el botón superior y USB-C. Soporta Apple Pencil 2 y es ideal para leer, tomar notas o trabajar en movilidad."),
                Devices(nameDevices: "iPad Pro 11\"", priceDevices: "Desde 50,00 €/mes o 1.199 €", imageDevices: UIImage(named: "pro11")!, descriptionDevices:"Con el chip M4 y pantalla OLED Tandem, el iPad Pro 11” es una obra maestra tecnológica. Ofrece un rendimiento excepcional para tareas creativas profesionales, con compatibilidad con Apple Pencil Pro y Magic Keyboard actualizado. Su sistema de cámaras, conectividad 5G y USB-C con Thunderbolt lo convierten en el dispositivo definitivo para artistas, ingenieros y creadores."),
                Devices(nameDevices: "iPad Pro 12.9\"", priceDevices: "Desde 58,29 €/mes o 1.399 €", imageDevices: UIImage(named: "pro12.9")!, descriptionDevices:"Este modelo es perfecto para quienes necesitan una pantalla grande sin comprometer la potencia. Con chip M2, pantalla Liquid Retina XDR y compatibilidad con Apple Pencil 2, es ideal para edición de vídeo, ilustración digital y diseño profesional. Su rendimiento gráfico y batería de larga duración lo hacen inigualable."),
                Devices(nameDevices: "iPad Pro 13\"", priceDevices: "Desde 58,29 €/mes o 1.399 €", imageDevices: UIImage(named: "pro13")!, descriptionDevices:"La iPad Pro más grande y potente jamás creada. Equipada con el chip M4, pantalla OLED Tandem de altísima calidad y compatibilidad con Apple Pencil Pro, es una herramienta profesional de vanguardia. Ideal para animación 3D, edición cinematográfica y trabajo técnico avanzado.")
            ]
            case "Apple Watch":
            devices = [
                Devices(nameDevices: "AppleWatch Series10", priceDevices: "Desde 18,71 €/mes o 449 €", imageDevices: UIImage(named: "series10")!, descriptionDevices:"Con un rediseño completo y pantalla más grande, el Series 10 ofrece nuevas funciones de salud, como seguimiento del estrés, análisis del sueño avanzado y sensores mejorados. El chip S10 mejora la eficiencia y la fluidez del sistema. Ideal para quienes desean lo último en salud, deporte y conectividad."),
                Devices(nameDevices: "Apple Watch Series 9", priceDevices: "Desde 16,63 €/mes o 399 €", imageDevices: UIImage(named: "series9")!, descriptionDevices:"Integra el chip S9 con capacidades mejoradas de dictado, interacción por gestos (doble toque) y mayor brillo en pantalla. Incorpora el sensor de temperatura y seguimiento de ciclo menstrual. Con watchOS 10, ofrece una experiencia más personalizada y potente para el día a día."),
                Devices(nameDevices: "Apple Watch Series 8", priceDevices: "Desde 14,54 €/mes o 349 €", imageDevices: UIImage(named: "series8")!, descriptionDevices:"Incluye sensores avanzados para ECG, oxígeno en sangre y temperatura corporal. Con detección de caídas, accidentes y autonomía de hasta 18 horas, es ideal para el bienestar y la seguridad diaria. Compatible con múltiples correas y estilos."),
                Devices(nameDevices: "Apple Watch Series 7", priceDevices: "Desde 12,46 €/mes o 299 €", imageDevices: UIImage(named: "series7")!, descriptionDevices:"Con pantalla más grande y bordes más finos, este modelo mejora la legibilidad y usabilidad. Resistente al polvo, agua y golpes, es perfecto para usuarios activos. Integra sensores de salud y ofrece carga rápida."),
                Devices(nameDevices: "Apple Watch SE 2", priceDevices: "Desde 11,63 €/mes o 279 €", imageDevices: UIImage(named: "se2")!, descriptionDevices:"Una excelente opción económica con gran parte de las funciones esenciales: seguimiento de actividad, frecuencia cardíaca, notificaciones y detección de accidentes. Su diseño ligero y potente chip S8 lo hacen perfecto para cualquier usuario."),
                Devices(nameDevices: "Apple Watch SE 1", priceDevices: "Desde 9,96 €/mes o 239 €", imageDevices: UIImage(named: "se1")!, descriptionDevices:"Versátil y accesible, el SE original ofrece funciones esenciales de seguimiento, notificaciones y conectividad con iPhone. Ideal para iniciarse en el mundo del Apple Watch."),
                Devices(nameDevices: "Apple Watch Ultra 2", priceDevices: "Desde 37,46 €/mes o 899 €", imageDevices: UIImage(named: "ultra")!, descriptionDevices:"Diseñado para deportistas extremos y aventureros. Con caja de titanio de 49 mm, pantalla con brillo de 3000 nits, GPS de doble frecuencia, resistencia al agua de 100 metros y autonomía de hasta 36 horas. Ideal para triatlones, senderismo, buceo y más.")
            ]
            
            case "AirPods":
            devices = [
                Devices(nameDevices: "AirPods (2ª gen)", priceDevices: "Desde 6,21 €/mes o 149 €", imageDevices: UIImage(named: "2")!, descriptionDevices:"Los AirPods originales con chip H1 ofrecen emparejamiento instantáneo, sonido nítido y acceso a Siri con solo tu voz. Ideales para uso diario con buena calidad de sonido y autonomía de hasta 5 horas."),
                Devices(nameDevices: "AirPods (3ª gen)", priceDevices: "Desde 8,71 €/mes o 209 €", imageDevices: UIImage(named: "3")!, descriptionDevices:"Mejoras en calidad de audio con ecualización adaptativa, seguimiento dinámico de la cabeza para audio espacial y diseño más ergonómico. Ofrecen hasta 6 horas de reproducción continua y resistencia al sudor"),
                Devices(nameDevices: "AirPods (4ª gen)", priceDevices: "Desde 8,71 €/mes o 209 €", imageDevices: UIImage(named: "4")!, descriptionDevices:"Última generación con mejor cancelación de ruido pasiva, calidad de sonido optimizada y autonomía ampliada. Incluyen detección de conversación y mayor integración con dispositivos Apple."),
                Devices(nameDevices: "AirPods Pro (1ª gen)", priceDevices: "Desde 11,63 €/mes o 279 €", imageDevices: UIImage(named: "pro1")!, descriptionDevices:"Introducen cancelación activa de ruido, modo ambiente, puntas de silicona intercambiables y audio espacial. Ideales para escuchar música sin distracciones y recibir llamadas con claridad."),
                Devices(nameDevices: "AirPods Pro (2ª gen)", priceDevices: "Desde 11,63 €/mes o 279 €", imageDevices: UIImage(named: "pro2")!, descriptionDevices:"Con chip H2, mejoran notablemente la cancelación de ruido y calidad de sonido. Incluyen control de volumen táctil, estuche con altavoz integrado, y soporte para audio adaptativo y seguimiento dinámico de cabeza."),
                Devices(nameDevices: "AirPods Max", priceDevices: "Desde 24,13 €/mes o 579 €", imageDevices: UIImage(named: "max")!, descriptionDevices:"Auriculares de diadema premium con cancelación activa de ruido, audio espacial, calidad de sonido de alta fidelidad y materiales de lujo. Perfectos para audiófilos, creativos o uso profesional en estudio.")
           ]
        default:
            devices = []
            
        }

    }



    override func numberOfSections(in tableView: UITableView) -> Int {

        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {

        return devices.count
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "devicesIdentifier", for: indexPath) as! DevicesTableViewCell
        
        cell.DeviceName2.text = devices[indexPath.row].nameDevices
        cell.DevicePrice.text = devices[indexPath.row].priceDevices
        cell.DeviceImage2.image = devices[indexPath.row].imageDevices
        
        return cell
    }

    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 120
        
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        let destinationVC = segue.destination as! DetailViewController
        
        let selectedRow = tableView.indexPathForSelectedRow!.row
        
        destinationVC.detailName = devices[selectedRow].nameDevices
        destinationVC.detailPrice = devices[selectedRow].priceDevices
        destinationVC.detailImage = devices[selectedRow].imageDevices
        destinationVC.detailText = devices[selectedRow].descriptionDevices
    }
    


    
}



