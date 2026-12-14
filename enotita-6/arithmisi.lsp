(defun c:ARITHM (/ n first_n last_n h k pt)
  (setq n (getint "\nΠρώτος αριθμός: "))

  (if n
    (progn
      (setq first_n n)
      (setq h (getreal "\nΎψος γραμμάτων <2.0>: "))
      (if (null h)
        (setq h 2.0)
      )

      (setq k 0)
      (while
        (setq pt (getpoint "\nΕπιλέξτε σημείο για γεωτεμάχιο <Enter για τέλος>: "))
        (entmake
          (list
            '(0 . "TEXT")
            (cons 10 pt)
            (cons 40 h)
            (cons 1 (itoa n))
            '(50 . 0.0)
            '(72 . 0)
            '(73 . 0)
          )
        )
        (setq last_n n)
        (setq n (1+ n))
        (setq k (1+ k))
      )

      (if (> k 0)
        (princ
          (strcat
            "\nΓράφτηκαν " (itoa k)
            " αριθμοί, από " (itoa first_n)
            " έως " (itoa last_n)
            "."
          )
        )
        (princ "\nΓράφτηκαν 0 αριθμοί")
      )
    )
  )
  (princ)
)
