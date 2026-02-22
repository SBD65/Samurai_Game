import SpriteKit
import GameplayKit

class GameScene: SKScene {
    
    // Oyuncu nesnesi
    private var player: SKSpriteNode!
    let attackTexture = SKTexture(imageNamed: "s+attack")
    let normalTexture = SKTexture(imageNamed: "kahraman")
    // Hareket bayrakları
    private var isAPressed = false
    private var isDPressed = false
    private var isWPressed = false
    private var isSPressed = false
    private var isMouseLeftPressed = false
    private var isSpacePressed = false
    // Hız ve Zaman
    private let moveSpeed: CGFloat = 250.0
    private var lastUpdateTime: TimeInterval = 0
    
    override func didMove(to view: SKView) {
        setupPlayer()
    }
    func Roll() {
        // Eğer zaten bir vuruş veya takla aksiyonu varsa yeni takla başlatma
        guard player.action(forKey: "vuruş_aksiyonu") == nil else { return }
        
        if let takla = SKAction(named: "roll1") {
            player.run(takla, withKey: "vuruş_aksiyonu")
            print("Takla atılıyor...")
        }
    }
    func S_Attack(){
       
        guard player.action(forKey: "vuruş_aksiyonu") == nil else { return }
        
        if let takla = SKAction(named: "attack3_s") {
            player.run(takla, withKey: "vuruş_aksiyonu")
            print("s_attack")
        }
    }
    func normalPlayer(){
        player.texture = normalTexture;
        let scale: CGFloat = 1 // Resmi %50 küçültür ama oran aynı kalır
        player.setScale(scale)
    }
    func setupPlayer() {
        let texture = SKTexture(imageNamed: "kahraman")
        
        // Texture'ın orijinal boyutlarını kullanarak sprite oluştur
        player = SKSpriteNode(texture: texture)
        
        // EĞER resim çok büyükse ve küçültmek istiyorsan oranı bozmadan yap:
        let scale: CGFloat = 0.5 // Resmi %50 küçültür ama oran aynı kalır
        player.setScale(scale)
        
        player.position = .zero
        player.zPosition = 1
        addChild(player)
    }
    
    // Mac için klavye girişleri
    override func keyDown(with event: NSEvent) {
        switch event.keyCode {
        case 1: isSPressed = true // 'S'
        case 0: isAPressed = true; flipPlayer(direction: "right")
        case 2: isDPressed = true; flipPlayer(direction: "left")
        case 13: isWPressed = true
        case 49: isSpacePressed = true
        default: break
        }
    }
    
    override func keyUp(with event: NSEvent) {
        switch event.keyCode {
        case 1: isSPressed = false // 'S'
        case 0: isAPressed = false; flipPlayer(direction: "right")
        case 2: isDPressed = false; flipPlayer(direction: "left")
        case 13: isWPressed = false
        case 49: isSpacePressed = false
        default: break
        }
    }
    // Mouse Sol Tık Basıldı
    override func mouseDown(with event: NSEvent) {
        isMouseLeftPressed = true
    }

    // Mouse Bırakıldı
    override func mouseUp(with event: NSEvent) {
        isMouseLeftPressed = false
    }
 
    func flipPlayer(direction: String) {
        if direction == "left" {
            player.xScale = abs(player.xScale)
        } else {
            player.xScale = abs(player.xScale) * -1
        }
    }
    
    override func update(_ currentTime: TimeInterval) {
        if lastUpdateTime == 0 { lastUpdateTime = currentTime }
        let dt = currentTime - lastUpdateTime
        lastUpdateTime = currentTime
        
        var dx: CGFloat = 0
        var dy: CGFloat = 0
        
        // 1. DURUM KONTROLÜ (Öncelik Sırası)
        if isMouseLeftPressed && isSPressed {
            S_Attack()
        } else if isSpacePressed {
            Roll()
        } else {
           
            if player.texture != normalTexture {
                normalPlayer()
            }
        }

        // 2. HAREKET MANTIĞI
        if isAPressed { dx -= moveSpeed }
        if isDPressed { dx += moveSpeed }
        if isWPressed { dy += moveSpeed }
        // Y sınırı kontrolün güzel
        if isSPressed && !isMouseLeftPressed && player.position.y > -150 { dy -= moveSpeed }

        if dx != 0 && dy != 0 {
            let multiplier: CGFloat = 0.707
            dx *= multiplier
            dy *= multiplier
        }
        
        if dx != 0 || dy != 0 {
            player.position.x += dx * CGFloat(dt)
            player.position.y += dy * CGFloat(dt)
            
            
        }
    }
}
