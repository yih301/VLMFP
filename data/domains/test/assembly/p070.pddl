(define (problem assembly)
  (:domain assembly)

  (:objects
    gray purple red yellow
  )

  (:init
    (arm-empty)

    (not (is-upright gray))
    (is-upright purple)
    (not (is-upright red))
    (not (is-upright yellow))
    (not (inserted gray))
    (inserted purple)
    (not (inserted red))
    (not (inserted yellow))

    (depends-on purple gray)
    (depends-on purple gray)
    (depends-on red yellow)
    (depends-on red yellow)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted gray)
      (inserted purple)
      (inserted red)
      (inserted yellow)
    )
  )
)
