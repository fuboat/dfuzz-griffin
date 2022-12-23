WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_0.c4 as c1, 
    subq_0.c4 as c2, 
    (select student_id from students)
       as c3, 
    subq_0.c1 as c4, 
    subq_0.c2 as c5, 
    subq_0.c2 as c6, 
    subq_0.c4 as c7, 
    case when subq_0.c6 XOR
-- 160720214
 case when null LIKE
-- 749856158
 (select ttt from students3)
               then null else null end
           then subq_0.c4 else subq_0.c4 end
       as c8, 
    subq_0.c0 as c9
  from 
    (select  
          ref_1.student_id4 as c0, 
          (select student_id2 from students)
             as c1, 
          ref_1.student_id4 as c2, 
          ref_0.student_id3 as c3, 
          ref_0.student_id2 as c4, 
          (select student_id4 from students3)
             as c5, 
          ref_0.student_id as c6
        from 
          students as ref_0
              left join students3 as ref_1
              on (ref_0.student_id2 = ref_1.student_id4 )
            inner join students3 as ref_2
            on (ref_1.student_id4 = ref_2.student_id4 )
        where (select student_id3 from students)
             is NULL) as subq_0
  where EXISTS (
    select  
        subq_0.c2 as c0, 
        ref_3.ttt as c1, 
        case when EXISTS (
            select  
                subq_0.c6 as c0, 
                ref_4.student_id2 as c1
              from 
                students as ref_4
              where (ref_3.xxxxxxxx <>
-- 632236820
 subq_0.c2) 
                and ((1=1))) then ref_3.student_id4 else ref_3.student_id4 end
           as c2, 
        subq_0.c5 as c3
      from 
        students3 as ref_3
      where EXISTS (
        select  
            ref_5.xxxxxxxx as c0, 
            ref_5.ttt as c1
          from 
            students3 as ref_5
          where subq_0.c0 ^
-- 1694518525
 ref_3.ttt))), 

jennifer_1 AS (select  
    ref_15.student_id as c0, 
    (select xxxxxxxx from students3)
       as c1, 
    ref_9.student_id3 as c2, 
    ref_8.xxxxxxxx as c3
  from 
    students3 as ref_6
              inner join students as ref_7
                inner join students3 as ref_8
                on (ref_8.xxxxxxxx LIKE
-- 1857201477
 ref_8.xxxxxxxx)
              on (ref_7.student_id3 <=
-- 838293456
 ref_6.student_id4)
            inner join students as ref_9
            on (ref_9.student_id3 >=
-- 1904545986
 ref_8.ttt)
          inner join students3 as ref_10
            right join students3 as ref_11
            on ((((((ref_10.ttt MOD
-- 1099722045
 ref_11.xxxxxxxx) 
                        or ((select ttt from students3)
                             /
-- 667832997
 ref_11.ttt)) 
                      or ((1=1))) 
                    or (((1<>1)) 
                      and (ref_10.xxxxxxxx ||
-- 464563928
 ref_11.ttt))) 
                  and (ref_10.student_id4 LIKE
-- 2012444768
 ref_10.xxxxxxxx)) 
                or ((select student_id4 from students3)
                     <>
-- 462761744
 ref_11.student_id4))
          on (ref_8.ttt &&
-- 354474841
 (select student_id4 from students3)
                )
        left join students3 as ref_12
          right join students3 as ref_13
          on (ref_13.xxxxxxxx >
-- 581030215
 ref_12.xxxxxxxx)
        on (ref_10.xxxxxxxx = ref_12.xxxxxxxx )
      inner join students as ref_14
          inner join students as ref_15
          on (ref_14.student_id2 is NULL)
        left join students3 as ref_16
        on ((1=1))
      on (ref_6.student_id4 OR
-- 157207535
 ref_15.student_id3)
  where ref_16.ttt ||
-- 718088972
 ref_10.xxxxxxxx)
select  
    subq_1.c4 as c0, 
    subq_1.c1 as c1, 
    subq_1.c2 as c2, 
    (select student_id from students)
       as c3, 
    subq_1.c4 as c4, 
    subq_1.c0 as c5
  from 
    (select  
          ref_17.c3 as c0, 
          ref_17.c1 as c1, 
          ref_17.c1 as c2, 
          (select student_id4 from students3)
             as c3, 
          ref_17.c3 as c4
        from 
          jennifer_1 as ref_17
        where (ref_17.c3 >=
-- 1345815918
 ref_17.c3) 
          or ((1<>1))) as subq_1
  where subq_1.c3 MOD
-- 1187284596
 nullif(SHA
-- 380072447
(
        VALUES
-- 2117527977
(
          subq_1.c0)),
      (select ttt from students3)
        )
