(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown gray pink red
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (is-upright gray)
    (not (is-upright pink))
    (is-upright red)
    (inserted blue)
    (inserted brown)
    (inserted gray)
    (not (inserted pink))
    (inserted red)

    (depends-on brown blue)
    (depends-on brown blue)
    (depends-on gray blue)
    (depends-on gray blue)
    (depends-on pink brown)
    (depends-on pink brown)
    (depends-on red blue)
    (depends-on red blue)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted gray)
      (inserted pink)
      (inserted red)
    )
  )
)
