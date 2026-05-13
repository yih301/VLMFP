(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray orange pink yellow
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (is-upright gray)
    (is-upright orange)
    (is-upright pink)
    (is-upright yellow)
    (not (inserted blue))
    (inserted gray)
    (inserted orange)
    (inserted pink)
    (inserted yellow)

    (depends-on gray orange)
    (depends-on gray orange)
    (depends-on pink orange)
    (depends-on pink orange)
    (depends-on yellow gray)
    (depends-on yellow gray)
    (depends-on blue yellow)
    (depends-on blue yellow)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted gray)
      (inserted orange)
      (inserted pink)
      (inserted yellow)
    )
  )
)
