(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown gray purple yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (is-upright gray)
    (is-upright purple)
    (is-upright yellow)
    (inserted blue)
    (inserted brown)
    (not (inserted gray))
    (inserted purple)
    (inserted yellow)

    (depends-on gray brown)
    (depends-on gray brown)
    (depends-on purple blue)
    (depends-on purple blue)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted gray)
      (inserted purple)
      (inserted yellow)
    )
  )
)
