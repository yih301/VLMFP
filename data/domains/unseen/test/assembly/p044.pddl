(define (problem assembly)
  (:domain assembly)

  (:objects
    brown gray pink purple yellow
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright gray)
    (is-upright pink)
    (is-upright purple)
    (is-upright yellow)
    (inserted brown)
    (not (inserted gray))
    (inserted pink)
    (inserted purple)
    (inserted yellow)

    (depends-on pink yellow)
    (depends-on pink yellow)
    (depends-on purple brown)
    (depends-on purple brown)
    (depends-on yellow brown)
    (depends-on yellow brown)
    (depends-on gray purple)
    (depends-on gray purple)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted gray)
      (inserted pink)
      (inserted purple)
      (inserted yellow)
    )
  )
)
