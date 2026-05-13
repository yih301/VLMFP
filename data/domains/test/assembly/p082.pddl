(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown gray pink
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (not (is-upright brown))
    (is-upright gray)
    (is-upright pink)
    (not (inserted blue))
    (not (inserted brown))
    (inserted gray)
    (not (inserted pink))

    (depends-on blue pink)
    (depends-on blue pink)
    (depends-on brown blue)
    (depends-on brown blue)
    (depends-on gray pink)
    (depends-on gray pink)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted gray)
      (inserted pink)
    )
  )
)
