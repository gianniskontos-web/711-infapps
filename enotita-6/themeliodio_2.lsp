(defun c:THM2 (/ p1 p2 dx dy dist ang_acad ang_grad dir_grad)
  (setq p1 (getpoint "\nΕπιλέξτε το πρώτο σημείο (Α): "))
  (if p1
    (progn
      (setq p2 (getpoint p1 "\nΕπιλέξτε το δεύτερο σημείο (Β): "))
      (if p2
        (progn
          (setq dx (- (car p2) (car p1)))
          (setq dy (- (cadr p2) (cadr p1)))
          (setq dist (distance p1 p2))

          ;; angle επιστρέφει ακτίνια από την Ανατολή, αντίθετα με τη φορά των δείκτων.
          (setq ang_acad (angle p1 p2))
          (setq ang_grad (* ang_acad (/ 200.0 pi)))

          ;; Μετατροπή σε γωνία διεύθυνσης: από τον Βορρά, δεξιότροφα.
          (setq dir_grad (- 100.0 ang_grad))
          (while (< dir_grad 0.0)
            (setq dir_grad (+ dir_grad 400.0))
          )
          (while (>= dir_grad 400.0)
            (setq dir_grad (- dir_grad 400.0))
          )

          (princ
            (strcat
              "\nΔΧ = " (rtos dx 2 3)
              "   ΔΥ = " (rtos dy 2 3)
              "   Απόσταση = " (rtos dist 2 3)
              "   Γωνία διεύθυνσης = " (rtos dir_grad 2 4) " grad"
            )
          )
        )
        (princ "\nΔεν επιλέχθηκε δεύτερο σημείο.")
      )
    )
    (princ "\nΔεν επιλέχθηκε πρώτο σημείο.")
  )
  (princ)
)
