(defstruct ocorrencia nome ritual nivel-medo agentes-enviados)

(defun soma-medo-recursiva (lista)
  (if (null lista)
      0
      (+ (ocorrencia-nivel-medo (car lista))
         (soma-medo-recursiva (cdr lista)))))

(defun analise-final-lista-ocorrencias (lista)
  (let* ((total (soma-medo-recursiva lista))
         (n (length lista))
         (media (if (> n 0) (/ total n) 0)))
    (mapcar #'ocorrencia-nome
            (remove-if-not
             (lambda (oc)
               (and (> (ocorrencia-agentes-enviados oc) 3)
                    (> (ocorrencia-nivel-medo oc) media)))
             lista))))

(defparameter *ocorrencias-exemplo*
  (list
    (make-ocorrencia :nome "Ritual A" :ritual "A1" :nivel-medo 80 :agentes-enviados 5)
    (make-ocorrencia :nome "Ritual B" :ritual "B1" :nivel-medo 30 :agentes-enviados 2)
    (make-ocorrencia :nome "Ritual C" :ritual "C1" :nivel-medo 60 :agentes-enviados 4)
    (make-ocorrencia :nome "Ritual D" :ritual "D1" :nivel-medo 20 :agentes-enviados 6)))

(soma-medo-recursiva *ocorrencias-exemplo*)
(analise-final-lista-ocorrencias *ocorrencias-exemplo*)
