(define (problem assembly)
  (:domain assembly)

  (:objects
    orange purple yellow
  )

  (:init
    (arm-empty)

    (is-upright orange)
    (is-upright purple)
    (is-upright yellow)
    (inserted orange)
    (inserted purple)
    (not (inserted yellow))

    (depends-on orange purple)
    (depends-on orange purple)
    (depends-on yellow purple)
    (depends-on yellow purple)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted orange)
      (inserted purple)
      (inserted yellow)
    )
  )
)
