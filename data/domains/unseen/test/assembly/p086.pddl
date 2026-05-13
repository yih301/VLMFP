(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown gray pink purple red
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (not (is-upright gray))
    (not (is-upright pink))
    (is-upright purple)
    (not (is-upright red))
    (inserted blue)
    (not (inserted brown))
    (not (inserted gray))
    (not (inserted pink))
    (not (inserted purple))
    (not (inserted red))

    (depends-on brown pink)
    (depends-on brown pink)
    (depends-on gray pink)
    (depends-on gray pink)
    (depends-on blue brown)
    (depends-on blue brown)
    (depends-on purple gray)
    (depends-on purple gray)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted gray)
      (inserted pink)
      (inserted purple)
      (inserted red)
    )
  )
)
