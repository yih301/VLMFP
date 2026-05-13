(define (problem assembly)
  (:domain assembly)

  (:objects
    brown gray pink red
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright gray)
    (is-upright pink)
    (not (is-upright red))
    (inserted brown)
    (inserted gray)
    (inserted pink)
    (not (inserted red))

    (depends-on brown gray)
    (depends-on brown gray)
    (depends-on pink brown)
    (depends-on pink brown)
    (depends-on red brown)
    (depends-on red brown)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted gray)
      (inserted pink)
      (inserted red)
    )
  )
)
