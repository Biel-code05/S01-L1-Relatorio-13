(defun calcula-dosagem (peso idade)
  (cond
    ((or (< idade 5) (< peso 20)) 10)
    ((and (>= idade 5) (<= idade 12) (>= peso 20)) 25)
    (t 50)))

(defun ajusta-preco (preco nome)
  (cond
    ((string-equal nome "Ginseng") (* preco 3.0))
    ((or (string-equal nome "Lótus") (string-equal nome "Lotus")) (* preco 1.5))
    (t preco)))

(calcula-dosagem 60 14)
(ajusta-preco 10 "Lótus")
