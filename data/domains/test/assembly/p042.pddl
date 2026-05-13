(define (problem assembly)
  (:domain assembly)

  (:objects
    blue green pink purple yellow
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (is-upright green)
    (is-upright pink)
    (not (is-upright purple))
    (is-upright yellow)
    (not (inserted blue))
    (inserted green)
    (not (inserted pink))
    (not (inserted purple))
    (inserted yellow)

    (depends-on pink green)
    (depends-on pink green)
    (depends-on purple pink)
    (depends-on purple pink)
    (depends-on yellow green)
    (depends-on yellow green)
    (depends-on blue green)
    (depends-on blue green)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted green)
      (inserted pink)
      (inserted purple)
      (inserted yellow)
    )
  )
)
