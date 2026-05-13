(define (problem assembly)
  (:domain assembly)

  (:objects
    brown gray orange purple
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright gray)
    (is-upright orange)
    (is-upright purple)
    (not (inserted brown))
    (not (inserted gray))
    (inserted orange)
    (inserted purple)

    (depends-on brown gray)
    (depends-on brown gray)
    (depends-on gray purple)
    (depends-on gray purple)
    (depends-on orange purple)
    (depends-on orange purple)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted gray)
      (inserted orange)
      (inserted purple)
    )
  )
)
