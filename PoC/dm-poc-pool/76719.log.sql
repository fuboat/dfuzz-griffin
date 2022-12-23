WITH 
jennifer_0 AS (select  
    case when (subq_0.c1 LIKE
-- 783368690
 subq_0.c1) 
        and ((1=1)) then subq_0.c0 else subq_0.c0 end
       as c0, 
    subq_0.c1 as c1, 
    case when subq_0.c0 LIKE
-- 1102520059
 (select xxxxxxxx from students3)
           then subq_0.c1 else subq_0.c1 end
       as c2, 
    subq_0.c1 as c3, 
    subq_0.c1 as c4, 
    subq_0.c1 as c5, 
    subq_0.c0 as c6
  from 
    (select  
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  ref_0.student_id2 as c1
                from 
                  students as ref_1
                where cast(null as TEXT) LIKE
-- 2044897763
 ref_0.student_id) then ref_0.student_id else ref_0.student_id end
             as c0, 
          ref_0.student_id as c1
        from 
          students as ref_0
        where (select student_id from students)
             MOD
-- 1365180540
 ref_0.student_id) as subq_0
  where (((cast(coalesce((select student_id2 from students)
              ,
            subq_0.c0) as INT) is not NULL) 
        and ((subq_0.c0 <
-- 424238335
 subq_0.c1) 
          or (((subq_0.c0 LIKE
-- 783368690
 85) 
              and ((subq_0.c1 <=
-- 719885386
 subq_0.c0) 
                and ((subq_0.c1 is NULL) 
                  and (subq_0.c1 ==
-- 1189641421
 subq_0.c1)))) 
            and ((cast(null as TEXT) LIKE
-- 2044897763
 subq_0.c0) 
              and ((subq_0.c1 LIKE
-- 783368690
 subq_0.c0) 
                and (subq_0.c1 is not NULL)))))) 
      and (subq_0.c0 ==
-- 1189641421
 subq_0.c0)) 
    or (subq_0.c0 is NULL))
select  
    subq_1.c17 as c0, 
    subq_1.c9 as c1, 
    subq_1.c1 as c2, 
    case when ((subq_1.c1 is not NULL) 
          or (subq_1.c3 MOD
-- 1365180540
 subq_1.c14)) 
        or ((subq_1.c8 LIKE
-- 783368690
 subq_1.c14) 
          or ((((select xxxxxxxx from students3)
                   LIKE
-- 1967513926
 (select xxxxxxxx from students3)
                  ) 
              and (subq_1.c10 <
-- 424238335
 (select student_id from students)
                  )) 
            and (subq_1.c4 >=
-- 1350490027
 subq_1.c6))) then subq_1.c16 else subq_1.c16 end
       as c3, 
    subq_1.c10 as c4, 
    subq_1.c10 as c5, 
    subq_1.c15 as c6
  from 
    (select  
          ref_4.student_id3 as c0, 
          ref_3.c1 as c1, 
          ref_3.c6 as c2, 
          ref_4.student_id as c3, 
          (select student_id3 from students)
             as c4, 
          ref_4.student_id2 as c5, 
          ref_4.student_id3 as c6, 
          ref_2.c0 as c7, 
          ref_4.student_id2 as c8, 
          ref_4.student_id as c9, 
          (select student_id2 from students)
             as c10, 
          cast(nullif(ref_4.student_id2,
            ref_2.c0) as INT) as c11, 
          ref_3.c6 as c12, 
          ref_2.c4 as c13, 
          ref_3.c3 as c14, 
          ref_3.c3 as c15, 
          12 as c16, 
          ref_4.student_id2 as c17, 
          ref_2.c4 as c18
        from 
          jennifer_0 as ref_2
              inner join jennifer_0 as ref_3
              on (((1<>1)) 
                  and (ref_3.c4 is NULL))
            right join students as ref_4
            on (ref_2.c0 <
-- 424238335
 4)
        where case when ref_4.student_id2 is not NULL then ref_2.c5 else ref_2.c5 end
             <=
-- 719885386
 ref_3.c2) as subq_1
  where subq_1.c4 >
-- 1025202362
 (select student_id from students)
      
