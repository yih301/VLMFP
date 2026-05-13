(define (problem assembly)
  (:domain assembly)

  (:objects
    blue orange pink purple yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright orange)
    (is-upright pink)
    (not (is-upright purple))
    (is-upright yellow)
    (inserted blue)
    (inserted orange)
    (inserted pink)
    (not (inserted purple))
    (inserted yellow)

    (depends-on orange yellow)
    (depends-on orange yellow)
    (depends-on yellow blue)
    (depends-on yellow blue)
    (depends-on pink yellow)
    (depends-on pink yellow)
    (depends-on purple blue)
    (depends-on purple blue)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted orange)
      (inserted pink)
      (inserted purple)
      (inserted yellow)
    )
  )
)
