import 'package:flutter/material.dart';

class Formulario extends StatefulWidget {
  const Formulario({super.key});

  @override
  State<Formulario> createState() => _FormularioState();
}

class _FormularioState extends State<Formulario> {
  //==============================================
  //variavel para controlar o estado do formulario
  final _nomeController = TextEditingController();
  final _emailController = TextEditingController();
  final _senhaController = TextEditingController();
  // final _descricaoController = TextEditingController();

  // bool _aceitaTermos = false;
  bool _politicaPrivacidade = false;
  double _sliderNumber = 0;
  String _opcao = "";
  bool _mostrarSenha = true;
  final _formKey = GlobalKey<FormState>();

  //==============================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //cabeçalho do app
      appBar: AppBar(
        title: Text("Formulário com validação"), //Título do app
      ),
      body: SingleChildScrollView(
        //permitir rolagem na tela

        //pading para dar espaço entre a borda da tela e os elementos
        child: Padding(
          padding: EdgeInsets.all(16),

          //formulario que vai conter todos os inputs
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment
                  .start, //alinhamento dos elementos a esquerda
              children: [
                //varios elementos
                Center(
                  child: SizedBox(
                    width: 120,
                    height: 120,
                    child: Stack(
                      //caixa que permite sobrepor elementos
                      alignment: Alignment.bottomCenter,
                      children: [
                        //elementos sobrepostos
                        CircleAvatar(
                          //foto do perfil
                          backgroundColor: const Color.fromARGB(
                            181,
                            224,
                            224,
                            224,
                          ),
                          radius: 60,
                          backgroundImage: AssetImage("images/shop.png"),
                        ),
                        //container para  estilizar fundo button
                        Container(
                          height: 60,
                          alignment: Alignment.topCenter,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(60),
                              bottomRight: Radius.circular(60),
                            ),
                          ),
                          child: TextButton(
                            onPressed: () {},
                            child: Column(
                              children: [
                                Icon(Icons.camera_alt),
                                Text("Editar"),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ), //termina a ação do avatar
                  ), //caixa)
                ), // FIm Imagem

                const SizedBox(height: 24),

                TextFormField(
                  controller: _nomeController,
                  validator: (valor) {
                    if (valor == null) {
                      return "Digite um nome válido";
                    }
                  },
                  decoration: InputDecoration(
                    label: Text("Nome"),
                    prefixIcon: Icon(Icons.person),
                  ),
                ),

                const SizedBox(height: 24),

                TextFormField(
                  controller: _emailController,
                  validator: (valor) {
                    if (valor == null) {
                      return "Digite um email";
                    }
                    if (!valor.contains("@")) {
                      return "Digite um email válido";
                    }
                  },
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    label: Text("Email"),
                    prefixIcon: Icon(Icons.email),
                  ),
                ),

                const SizedBox(height: 24),

                TextFormField(
                  controller: _senhaController,
                  validator: (valor) {
                    if (valor == null) {
                      return "Digite uma senha";
                    }
                    if (valor.length < 6) {
                      return "A senha deve conter no mínimo 6 caracteres";
                    }
                  },
                  obscureText: _mostrarSenha, //ocultar senha
                  decoration: InputDecoration(
                    label: Text("Senha"),
                    prefixIcon: Icon(Icons.lock),
                    suffix: IconButton(
                      onPressed: () => {
                        setState(() {
                          _mostrarSenha = !_mostrarSenha;
                        }),
                      },
                      icon: Icon(
                        _mostrarSenha ? Icons.visibility : Icons.visibility_off,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Checkbox(
                //   value: false,
                //   onChanged: (valor) {},
                //   semanticLabel: "Aceitar os termos de uso",
                // ),
                const SizedBox(height: 24),

                CheckboxListTile(
                  title: Text("Aceitar política de privacidade"),
                  value: _politicaPrivacidade,
                  onChanged: (valor) {
                    setState(() {
                      _politicaPrivacidade = valor ?? false;
                    });
                  },
                ),

                const SizedBox(height: 24),

                DropdownButton(
                  items: [
                    DropdownMenuItem(value: "Turma A", child: Text("Turma A")),
                    DropdownMenuItem(value: "Turma B", child: Text("Turma B")),
                    DropdownMenuItem(value: "Turma C", child: Text("Turma C")),
                  ],
                  onChanged: (valor) {
                    setState(() {
                      _opcao = valor.toString();
                    });
                  },
                ),

                Text(_opcao),

                const SizedBox(height: 24),
                Slider(
                  value: _sliderNumber,
                  label: '$_sliderNumber',
                  min: 0,
                  max: 10,
                  divisions: 10,
                  onChanged: (valor) {
                    setState(() {
                      _sliderNumber = valor.toDouble();
                    });
                  },
                ),

                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        // formulário válido, pode navegar ou salvar
                      }
                    },
                    child: Text("Enviar"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
