module nft_teste::meu_nft {
    use sui::display;
    use std::string::{Self, String};
    use sui::package::{Self, Publisher};
    public struct MEU_NFT has drop {}
    public struct MEU_NFT has key, store {
        id: UID,    # Identidade única (como Rg do NFT)
        name: String,   # Nomde do NFT
        description: String,    # Descrição do NFT
        url: String     # Link para a imagem
    }
    }
    fun init(otw: MEU_NFT, ctx: &mut TxContext) {
    let publisher = package::claim(otw, ctx);
    transfer::public_transfer(publisher, tx_context::sender(ctx));
    }
    entry fun mint(
    name: vector<u8>,        # Nome como lista de bytes
    description: vector<u8>, # Descrição como lista de bytes  
    url: vector<u8>,         # URL como lista de bytes
    ctx: &mut TxContext      # Contexto da transação
    ) {
    let nft = MeuNFT {
        id: object::new(ctx),
        name: string::utf8(name),
        description: string::utf8(description),
        url: string::utf8(url),
    };
    transfer::public_transfer(nft, tx_context::sender(ctx));
    }