(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown gray purple
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (is-upright brown)
    (not (is-upright gray))
    (is-upright purple)
    (not (inserted blue))
    (not (inserted brown))
    (not (inserted gray))
    (inserted purple)

    (depends-on blue purple)
    (depends-on blue purple)
    (depends-on gray brown)
    (depends-on gray brown)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted gray)
      (inserted purple)
    )
  )
)
