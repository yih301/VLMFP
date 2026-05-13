(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown pink purple red
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (not (is-upright brown))
    (not (is-upright pink))
    (is-upright purple)
    (is-upright red)
    (not (inserted blue))
    (not (inserted brown))
    (not (inserted pink))
    (not (inserted purple))
    (inserted red)

    (depends-on blue pink)
    (depends-on blue pink)
    (depends-on brown red)
    (depends-on brown red)
    (depends-on purple red)
    (depends-on purple red)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted pink)
      (inserted purple)
      (inserted red)
    )
  )
)
