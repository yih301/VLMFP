(define (problem assembly)
  (:domain assembly)

  (:objects
    gray orange pink purple yellow
  )

  (:init
    (arm-empty)

    (not (is-upright gray))
    (not (is-upright orange))
    (not (is-upright pink))
    (is-upright purple)
    (is-upright yellow)
    (not (inserted gray))
    (not (inserted orange))
    (not (inserted pink))
    (inserted purple)
    (inserted yellow)

    (depends-on orange pink)
    (depends-on orange pink)
    (depends-on pink gray)
    (depends-on pink gray)
    (depends-on yellow gray)
    (depends-on yellow gray)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted gray)
      (inserted orange)
      (inserted pink)
      (inserted purple)
      (inserted yellow)
    )
  )
)
