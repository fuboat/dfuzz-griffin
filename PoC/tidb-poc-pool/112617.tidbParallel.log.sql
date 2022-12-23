WITH 
jennifer_0 AS (select  
    ref_2.student_id3 as c0, 
    ref_2.student_id as c1, 
    subq_0.c2 as c2, 
    subq_0.c2 as c3, 
    ref_2.student_id2 as c4, 
    case when subq_0.c1 AND
-- 1558885773
 subq_0.c1 then ref_2.student_id else ref_2.student_id end
       as c5, 
    ref_2.student_id2 as c6, 
    ref_2.student_id3 as c7, 
    ref_2.student_id as c8, 
    subq_0.c3 as c9, 
    subq_0.c1 as c10, 
    ref_2.student_id as c11, 
    subq_0.c2 as c12, 
    subq_0.c5 as c13, 
    case when null <>
-- 919176092
 case when (select student_id from students)
               %
-- 397723426
 subq_0.c0 then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           then coalesce(subq_0.c1,
        subq_0.c5) else coalesce(subq_0.c1,
        subq_0.c5) end
       as c14, 
    (select student_id2 from students)
       as c15, 
    case when subq_0.c0 is NULL then log
-- 1354936716
(
        ref_2.student_id2,
        (select xxxxxxxx from students3)
          ) else log
-- 1354936716
(
        ref_2.student_id2,
        (select xxxxxxxx from students3)
          ) end
       as c16, 
    nullif(46,
      (select student_id4 from students3)
        ) as c17, 
    subq_0.c1 as c18, 
    ref_2.student_id as c19, 
    ref_2.student_id2 as c20
  from 
    (select  
            ref_0.student_id3 as c0, 
            ref_1.ttt as c1, 
            ref_1.ttt as c2, 
            ref_1.student_id4 as c3, 
            ref_0.student_id as c4, 
            ref_1.ttt as c5
          from 
            students as ref_0
              right join students3 as ref_1
              on (ref_0.student_id = ref_1.student_id4 )
          where ref_0.student_id is not NULL) as subq_0
      left join students as ref_2
      on (subq_0.c0 = ref_2.student_id )
  where (1<>1))
select  
    greatest
-- 106252006
(
      subq_1.c5,
      subq_1.c4) as c0, 
    subq_1.c3 as c1
  from 
    (select  
          ref_3.student_id4 as c0, 
          ref_3.xxxxxxxx as c1, 
          ref_4.student_id3 as c2, 
          ref_4.student_id as c3, 
          ref_3.ttt as c4, 
          ref_3.ttt as c5
        from 
          students3 as ref_3
            right join students as ref_4
              inner join students as ref_5
                left join jennifer_0 as ref_6
                on ((EXISTS (
                      select  
                          ref_6.c6 as c0, 
                          ref_5.student_id3 as c1, 
                          ref_6.c3 as c2, 
                          ref_5.student_id3 as c3, 
                          ref_7.c8 as c4, 
                          ref_5.student_id3 as c5, 
                          (select student_id4 from students3)
                             as c6, 
                          ref_6.c8 as c7, 
                          ref_5.student_id2 as c8
                        from 
                          jennifer_0 as ref_7
                        where (ref_7.c16 &&
-- 600531484
 (select student_id from students)
                              ) 
                          and (ref_7.c16 >=
-- 1116597074
 ref_6.c15))) 
                    or (ref_6.c10 is not NULL))
              on (ref_4.student_id = ref_6.c0 )
            on (ref_3.student_id4 = ref_6.c0 )
        where (ref_6.c4 XOR
-- 2105074994
 ref_6.c18) 
          or (ref_6.c12 is not NULL)) as subq_1
  where (subq_1.c3 is NULL) 
    or (subq_1.c1 <>
-- 2029700721
 VALUES
-- 982328914
(
        subq_1.c1))
