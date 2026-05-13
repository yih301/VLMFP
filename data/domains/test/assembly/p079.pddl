(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown gray red yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (not (is-upright gray))
    (not (is-upright red))
    (not (is-upright yellow))
    (inserted blue)
    (not (inserted brown))
    (not (inserted gray))
    (not (inserted red))
    (not (inserted yellow))

    (depends-on red blue)
    (depends-on red blue)
    (depends-on yellow blue)
    (depends-on yellow blue)
    (depends-on brown blue)
    (depends-on brown blue)
    (depends-on gray blue)
    (depends-on gray blue)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted gray)
      (inserted red)
      (inserted yellow)
    )
  )
)
