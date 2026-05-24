import 'dart:io';
import 'package:aula2_1/services/imagem_service.dart';

import 'package:flutter/material.dart';

class SeletorImagem extends StatelessWidget {
  final File? imagemAtual;
  final String? imagemExistente;
  final ValueChanged<File> quandoImagemSelecionada;

  const SeletorImagem({
    super.key,
    required this.imagemAtual,
    this.imagemExistente,
    required this.quandoImagemSelecionada,
  });

  Future<void> _abrirOpcoes(BuildContext context) async {
    final service = ImagemService();
    //OPçao de selecionar na gelaria
    Future<void> selecionarImagemGaleria(context) async {
      Navigator.pop(context);
      final img = await service.pegarDaGaleria();
      if (img != null) quandoImagemSelecionada(img);
    }

    //quando escolher a camera
    Future<void> abriCamera(contexto) async {
      Navigator.pop(context);
      final img = await service.tirarFoto();
      if (img != null) quandoImagemSelecionada(img);
    }

    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          alignment: WrapAlignment.center,
          children: [
            ListTile(
              leading: Icon(Icons.camera_alt),
              title: Text('Camera'),
              onTap: () async => await abriCamera(context),
            ),
            ListTile(
              leading: Icon(Icons.photo_library),
              title: Text('Galeria'),
              onTap: () async => await selecionarImagemGaleria(context),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // o primeiro elemento é o fundo
        Container(
          width: double.infinity,
          height: 150,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.blueGrey),
            borderRadius: BorderRadius.circular(8),
            image: imagemAtual != null
                ? DecorationImage(
                    image: FileImage(imagemAtual!),
                    fit: BoxFit.cover,
                  )
                : imagemExistente != null && imagemExistente!.isNotEmpty
                ? DecorationImage(
                    image: NetworkImage(imagemExistente!),
                    fit: BoxFit.cover,
                  )
                : null,
          ),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: IconButton(
            onPressed: () => _abrirOpcoes(context),
            icon: Icon(Icons.edit),
          ),
        ),
      ],
    );
  }
}
