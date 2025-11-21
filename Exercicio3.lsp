(defstruct item nome tipo preco forca-magica)

(defparameter *catalogo-itens*
  (list
    (make-item :nome "Espada Sombria" :tipo "Arma" :preco 100 :forca-magica 90)
    (make-item :nome "Adaga Curta" :tipo "Arma" :preco 40 :forca-magica 30)
    (make-item :nome "Poção Cura" :tipo "Pocao" :preco 10 :forca-magica 0)
    (make-item :nome "Amuleto Antigo" :tipo "Artefato" :preco 250 :forca-magica 120)))

(defun adiciona-imposto (preco)
  (* preco 1.15))

(defun bonus-maldicao-forca (forca)
  (if (> forca 80)
      (* forca 1.5)
      forca))

(defun processa-venda-catalogo (catalogo)
  (let* ((armas (remove-if-not (lambda (i)
                                 (string-equal (item-tipo i) "Arma"))
                               catalogo))
         (armas-imposto
          (mapcar (lambda (i)
                    (make-item :nome (item-nome i)
                               :tipo (item-tipo i)
                               :preco (adiciona-imposto (item-preco i))
                               :forca-magica (item-forca-magica i)))
                  armas))
         (armas-bonus
          (mapcar (lambda (i)
                    (cons (item-nome i)
                          (bonus-maldicao-forca (item-forca-magica i))))
                  armas)))
    (values armas-imposto armas-bonus)))

(processa-venda-catalogo *catalogo-itens*)
