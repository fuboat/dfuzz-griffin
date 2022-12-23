WITH 
jennifer_0 AS (select  
    TIMESTAMP
-- 8192177
(
      subq_0.c5,
      subq_0.c2) as c0, 
    subq_0.c7 as c1, 
    subq_0.c7 as c2, 
    subq_0.c4 as c3, 
    subq_0.c6 as c4, 
    subq_0.c5 as c5, 
    subq_0.c5 as c6, 
    subq_0.c1 as c7, 
    subq_0.c0 as c8, 
    subq_0.c0 as c9, 
    subq_0.c6 as c10
  from 
    (select  
          ref_0.student_id4 as c0, 
          ref_0.student_id4 as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_0.xxxxxxxx as c3, 
          ref_0.xxxxxxxx as c4, 
          ref_0.ttt as c5, 
          (select ttt from students3)
             as c6, 
          ref_0.ttt as c7
        from 
          students3 as ref_0
        where ref_0.student_id4 AND
-- 2134028943
 ref_0.xxxxxxxx) as subq_0
  where (subq_0.c5 <>
-- 2067598095
 subq_0.c3) 
    and (EXISTS (
      select  
          ref_1.student_id2 as c0
        from 
          students as ref_1
        where (subq_0.c4 &
-- 175453149
 50) 
          and (EXISTS (
            select  
                ref_1.student_id3 as c0, 
                ref_1.student_id2 as c1, 
                7 as c2, 
                ref_1.student_id2 as c3, 
                ref_1.student_id as c4, 
                ref_1.student_id2 as c5, 
                subq_0.c5 as c6, 
                subq_0.c5 as c7
              from 
                students3 as ref_2
              where (1=1))))))
select  
    subq_1.c3 as c0, 
    ref_6.xxxxxxxx as c1, 
    subq_1.c2 as c2, 
    ref_6.xxxxxxxx as c3
  from 
    students3 as ref_3
            inner join students3 as ref_4
              inner join students as ref_5
                inner join students3 as ref_6
                on (ref_5.student_id2 is not NULL)
              on (EXISTS (
                  select  
                      ref_5.student_id2 as c0, 
                      ref_4.xxxxxxxx as c1
                    from 
                      students3 as ref_7
                    where (1=1)))
            on (ref_3.student_id4 = ref_6.student_id4 )
          left join jennifer_0 as ref_8
          on (ref_4.xxxxxxxx ^
-- 941883880
 ref_5.student_id)
        left join students as ref_9
          inner join students3 as ref_10
              left join jennifer_0 as ref_11
              on (ref_10.ttt = ref_11.c0 )
            inner join students3 as ref_12
            on ((null |
-- 827910825
 (select ttt from students3)
                    ) 
                and (((1<>1)) 
                  and (ref_11.c1 >=
-- 1228015056
 ref_11.c8)))
          on (ref_9.student_id = ref_12.student_id4 )
        on (ref_6.xxxxxxxx &
-- 175453149
 ref_8.c9)
      inner join jennifer_0 as ref_13
          right join (select  
                ref_14.student_id2 as c0, 
                ref_14.student_id3 as c1, 
                ref_14.student_id2 as c2, 
                ref_14.student_id2 as c3
              from 
                students as ref_14
              where ((select ttt from students3)
                     <=
-- 1016536753
 (select ttt from students3)
                    ) 
                or ((1=1))) as subq_1
          on ((select xxxxxxxx from students3)
                 &
-- 526055435
 ref_13.c3)
        inner join students3 as ref_15
        on ((1<>1))
      on ((select student_id2 from students)
             is NULL)
  where ((select xxxxxxxx from students3)
         /
-- 1372914363
 ref_6.xxxxxxxx) 
    or (((VALUES
-- 1058725017
(
            ref_11.c2) LIKE
-- 661625290
 ref_3.xxxxxxxx) 
        and (ref_13.c7 LIKE
-- 641888835
 ref_11.c10)) 
      and ((select student_id4 from students3)
           ^
-- 78432299
 case when (1<>1) then ref_12.student_id4 else ref_12.student_id4 end
          ))
