(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray orange pink purple yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright gray)
    (not (is-upright orange))
    (is-upright pink)
    (is-upright purple)
    (is-upright yellow)
    (inserted blue)
    (inserted gray)
    (not (inserted orange))
    (inserted pink)
    (inserted purple)
    (inserted yellow)

    (depends-on gray blue)
    (depends-on gray blue)
    (depends-on orange blue)
    (depends-on orange blue)
    (depends-on purple gray)
    (depends-on purple gray)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted gray)
      (inserted orange)
      (inserted pink)
      (inserted purple)
      (inserted yellow)
    )
  )
)
