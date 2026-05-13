(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown pink purple
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (is-upright brown)
    (is-upright pink)
    (not (is-upright purple))
    (not (inserted blue))
    (not (inserted brown))
    (inserted pink)
    (not (inserted purple))

    (depends-on blue brown)
    (depends-on blue brown)
    (depends-on purple brown)
    (depends-on purple brown)
    (depends-on pink brown)
    (depends-on pink brown)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted pink)
      (inserted purple)
    )
  )
)
