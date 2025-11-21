(defstruct criatura nome ambiente periculosidade vida-media)

(defparameter *catalogo*
  (list
    (make-criatura :nome "Safe Shallows" :ambiente "Shallows" :periculosidade "Baixa" :vida-media 5)
    (make-criatura :nome "Reaper Leviathan" :ambiente "Deep" :periculosidade "Alta" :vida-media 200)
    (make-criatura :nome "Deep Sneaker" :ambiente "Deep" :periculosidade "Media" :vida-media 40)
    (make-criatura :nome "Coral Nibbler" :ambiente "Reef" :periculosidade "Baixa" :vida-media 8)))

(defun filtra-por-perigo (catalogo)
  (remove-if (lambda (c)
               (string-equal (criatura-periculosidade c) "Baixa"))
             catalogo))

(defun relatorio-profundidade-catalogo (catalogo)
  (mapcar (lambda (c)
            (format nil "~a: Vive em ~a"
                    (criatura-nome c)
                    (criatura-ambiente c)))
          (remove-if-not (lambda (c)
                           (string-equal (criatura-ambiente c) "Deep"))
                         catalogo)))

(filtra-por-perigo *catalogo*)
(relatorio-profundidade-catalogo *catalogo*)
