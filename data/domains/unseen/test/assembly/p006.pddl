(define (problem assembly)
  (:domain assembly)

  (:objects
    brown gray pink yellow
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright gray)
    (is-upright pink)
    (is-upright yellow)
    (inserted brown)
    (inserted gray)
    (inserted pink)
    (not (inserted yellow))

    (depends-on brown gray)
    (depends-on brown gray)
    (depends-on yellow gray)
    (depends-on yellow gray)
    (depends-on pink brown)
    (depends-on pink brown)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted gray)
      (inserted pink)
      (inserted yellow)
    )
  )
)
