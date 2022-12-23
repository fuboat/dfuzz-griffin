WITH 
jennifer_0 AS (select  
    subq_0.c4 as c0, 
    subq_0.c0 as c1, 
    case when 54 is not NULL then subq_0.c2 else subq_0.c2 end
       as c2, 
    subq_0.c1 as c3, 
    subq_0.c3 as c4, 
    subq_0.c1 as c5, 
    cast(coalesce(subq_0.c0,
      subq_0.c1) as DOUBLE) as c6, 
    subq_0.c0 as c7
  from 
    (select  
          ref_1.student_id as c0, 
          ref_1.student_id as c1, 
          ref_0.student_id2 as c2, 
          ref_1.student_id2 as c3, 
          case when EXISTS (
              select  
                  ref_2.student_id as c0, 
                  ref_2.student_id2 as c1
                from 
                  students as ref_2
                where (EXISTS (
                    select  
                        ref_2.student_id as c0, 
                        ref_3.student_id2 as c1, 
                        (select student_id from students)
                           as c2, 
                        ref_1.student_id2 as c3, 
                        ref_2.student_id2 as c4, 
                        ref_3.student_id2 as c5, 
                        ref_3.student_id as c6, 
                        ref_1.student_id2 as c7, 
                        ref_1.student_id as c8, 
                        ref_1.student_id2 as c9
                      from 
                        students as ref_3
                      where ref_2.student_id >
-- 976668784
 ref_1.student_id)) 
                  or (((ref_0.student_id2 is NULL) 
                      or ((1<>1))) 
                    or ((ref_2.student_id2 LIKE
-- 656184096
 ref_1.student_id) 
                      and (((1<>1)) 
                        and (ref_2.student_id2 LIKE
-- 1255251761
 ref_2.student_id2))))) then ref_1.student_id else ref_1.student_id end
             as c4, 
          ref_0.student_id2 as c5
        from 
          students as ref_0
            inner join students as ref_1
            on (ref_1.student_id ==
-- 158535326
 ref_1.student_id)
        where ref_0.student_id <
-- 891528784
 (select student_id from students)
            ) as subq_0
  where case when subq_0.c0 MOD
-- 1405097218
 subq_0.c1 then case when case when ((subq_0.c0 <>
-- 1026201114
 subq_0.c1) 
                or (subq_0.c2 LIKE
-- 656184096
 subq_0.c1)) 
              or ((subq_0.c0 =
-- 47830643
 subq_0.c0) 
                and (subq_0.c4 LIKE
-- 610645107
 subq_0.c5)) then subq_0.c4 else subq_0.c4 end
             <=
-- 2087770711
 subq_0.c1 then subq_0.c1 else subq_0.c1 end
         else case when case when ((subq_0.c0 <>
-- 1026201114
 subq_0.c1) 
                or (subq_0.c2 LIKE
-- 656184096
 subq_0.c1)) 
              or ((subq_0.c0 =
-- 47830643
 subq_0.c0) 
                and (subq_0.c4 LIKE
-- 610645107
 subq_0.c5)) then subq_0.c4 else subq_0.c4 end
             <=
-- 2087770711
 subq_0.c1 then subq_0.c1 else subq_0.c1 end
         end
       is not NULL)
select  
    ref_15.student_id as c0, 
    (select student_id2 from students)
       as c1, 
    ref_15.student_id2 as c2, 
    ref_14.student_id2 as c3, 
    (select student_id from students)
       as c4, 
    ref_4.student_id as c5, 
    ref_6.student_id as c6, 
    ref_13.student_id as c7, 
    ref_6.student_id as c8, 
    ref_12.student_id as c9, 
    ref_6.student_id2 as c10, 
    ref_8.student_id as c11, 
    ref_16.student_id as c12
  from 
    students as ref_4
        right join jennifer_0 as ref_5
        on ((ref_5.c5 LIKE
-- 1827946632
 (select student_id from students)
                ) 
            and ((ref_5.c1 LIKE
-- 1827946632
 ref_5.c3) 
              and (ref_5.c1 <
-- 891528784
 ref_5.c5)))
      right join students as ref_6
              inner join students as ref_7
              on ((ref_7.student_id LIKE
-- 610645107
 ref_7.student_id2) 
                  and (ref_6.student_id >
-- 976668784
 ref_6.student_id))
            right join students as ref_8
            on ((1=1))
          inner join students as ref_9
              inner join jennifer_0 as ref_10
              on (((1<>1)) 
                  and (ref_10.c2 LIKE
-- 1255251761
 ref_10.c2))
            left join students as ref_11
              right join students as ref_12
              on (ref_12.student_id =
-- 47830643
 ref_11.student_id)
            on (ref_10.c0 <
-- 891528784
 ref_10.c3)
          on ((1<>1))
        right join students as ref_13
            left join students as ref_14
              inner join students as ref_15
              on ((1=1))
            on (ref_15.student_id2 LIKE
-- 1255251761
 ref_15.student_id2)
          left join students as ref_16
          on ((1=1))
        on (ref_11.student_id2 LIKE
-- 1255251761
 (select student_id2 from students)
              )
      on (ref_9.student_id LIKE
-- 1827946632
 ref_10.c7)
  where ((1=1)) 
    or ((select student_id from students)
         is not NULL)
