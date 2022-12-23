WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c1 as c1, 
    (select student_id2 from students)
       as c2, 
    subq_0.c5 as c3, 
    subq_0.c5 as c4, 
    subq_0.c2 as c5, 
    59 as c6, 
    subq_0.c5 as c7, 
    subq_0.c1 as c8, 
    ROUND
-- 2023297005
(
      cast(subq_0.c0 as TEXT)) as c9, 
    subq_0.c0 as c10
  from 
    (select  
          ref_0.student_id2 as c0, 
          (select student_id2 from students)
             as c1, 
          case when (EXISTS (
                select  
                    ref_0.student_id2 as c0
                  from 
                    students as ref_1
                  where (select student_id from students)
                       LIKE
-- 1848764488
 ref_0.student_id2)) 
              and ((1=1)) then ref_0.student_id else ref_0.student_id end
             as c2, 
          ref_0.student_id2 as c3, 
          95 as c4, 
          ref_0.student_id as c5
        from 
          students as ref_0
        where ((ref_0.student_id =
-- 560838779
 ref_0.student_id) 
            or (ref_0.student_id =
-- 560838779
 ref_0.student_id)) 
          and ((ref_0.student_id <
-- 1963380683
 ref_0.student_id) 
            and (ref_0.student_id !=
-- 1101902255
 ref_0.student_id))) as subq_0
  where (subq_0.c2 <>
-- 1683951996
 subq_0.c2) 
    and (subq_0.c5 !=
-- 1101902255
 subq_0.c2))
select  
    ref_6.student_id2 as c0, 
    cast(coalesce(ref_10.c5,
      ref_7.c5) as DOUBLE) as c1, 
    ref_8.student_id2 as c2, 
    ref_7.c5 as c3
  from 
    students as ref_2
          right join students as ref_3
          on ((1<>1))
        left join students as ref_4
              left join students as ref_5
              on (cast(null as DOUBLE) !=
-- 1101902255
 ref_5.student_id)
            inner join students as ref_6
                right join jennifer_0 as ref_7
                on (ref_7.c3 !=
-- 1101902255
 ref_6.student_id)
              left join students as ref_8
              on (ref_6.student_id = ref_8.student_id )
            on ((((ref_8.student_id >
-- 1659933610
 ref_7.c3) 
                    or (ref_5.student_id <=
-- 732840718
 ref_6.student_id)) 
                  and (cast(null as DOUBLE) >
-- 1659933610
 ref_6.student_id)) 
                or ((1<>1)))
          inner join students as ref_9
          on (ref_6.student_id ==
-- 915666051
 ref_6.student_id)
        on (((ref_7.c3 <>
-- 1683951996
 ref_7.c4) 
              and (ref_7.c0 LIKE
-- 1133480685
 ref_7.c5)) 
            and ((1<>1)))
      right join jennifer_0 as ref_10
      on (ref_9.student_id = ref_10.c3 )
  where (select student_id from students)
       >=
-- 756459200
 ref_7.c3
