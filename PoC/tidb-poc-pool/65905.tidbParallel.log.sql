WITH 
jennifer_0 AS (select  
    BIT_LENGTH
-- 1779451238
(
      YEAR
-- 1379413094
(
        case when (select ttt from students3)
               LIKE
-- 777720504
 ref_6.student_id3 then (select ttt from students3)
             else (select ttt from students3)
             end
          )) as c0, 
    73 as c1, 
    ref_5.student_id3 as c2
  from 
    (select  
            ref_0.student_id as c0
          from 
            students as ref_0
          where EXISTS (
            select  
                ref_0.student_id2 as c0, 
                ref_1.student_id2 as c1, 
                ref_1.student_id3 as c2
              from 
                students as ref_1
              where ref_1.student_id is not NULL)) as subq_0
      left join (select  
              ref_2.xxxxxxxx as c0
            from 
              students3 as ref_2
            where (ref_2.xxxxxxxx MOD
-- 1874799051
 ref_2.xxxxxxxx) 
              or (ref_2.ttt OR
-- 1281830857
 ref_2.ttt)) as subq_1
        right join students as ref_3
          left join students as ref_4
              right join students as ref_5
              on (ref_4.student_id2 = ref_5.student_id )
            right join students as ref_6
            on (ref_5.student_id = ref_6.student_id )
          on (ref_5.student_id3 ||
-- 1941727088
 ref_6.student_id)
        on ((select student_id4 from students3)
               &&
-- 1610120709
 subq_1.c0)
      on (subq_0.c0 = ref_4.student_id )
  where (select ttt from students3)
       <>
-- 1850952926
 null)
select  
    AES_ENCRYPT
-- 1862292122
(
      case when (29 XOR
-- 1899058025
 subq_2.c0) 
          and (null ||
-- 765326717
 null) then coalesce(coalesce((select ttt from students3)
              ,
            (select ttt from students3)
              ),
          (select ttt from students3)
            ) else coalesce(coalesce((select ttt from students3)
              ,
            (select ttt from students3)
              ),
          (select ttt from students3)
            ) end
        ,
      subq_2.c3) as c0
  from 
    (select  
              ref_7.c2 as c0, 
              ref_7.c0 as c1, 
              (select xxxxxxxx from students3)
                 as c2, 
              ref_7.c1 as c3, 
              ref_7.c2 as c4, 
              ref_7.c1 as c5, 
              ref_7.c0 as c6, 
              ref_7.c1 as c7, 
              ref_7.c2 as c8, 
              ref_7.c1 as c9, 
              ref_7.c1 as c10, 
              ref_7.c1 as c11, 
              ref_7.c0 as c12, 
              ref_7.c0 as c13, 
              ref_7.c1 as c14, 
              ref_7.c2 as c15, 
              ref_7.c2 as c16, 
              ref_7.c1 as c17, 
              ref_7.c1 as c18, 
              ref_7.c1 as c19, 
              ref_7.c1 as c20, 
              (select student_id3 from students)
                 as c21
            from 
              jennifer_0 as ref_7
            where ref_7.c0 >=
-- 767066249
 ref_7.c2) as subq_2
        right join (select  
              ref_8.c0 as c0
            from 
              jennifer_0 as ref_8
            where ref_8.c0 is not NULL) as subq_3
        on (((1=1)) 
            or ((1=1)))
      right join (select  
            ref_9.c2 as c0, 
            ref_9.c0 as c1, 
            ref_9.c1 as c2, 
            ref_9.c1 as c3, 
            ref_9.c0 as c4, 
            ref_9.c1 as c5, 
            (select xxxxxxxx from students3)
               as c6, 
            ref_9.c0 as c7, 
            ref_9.c0 as c8, 
            ref_9.c2 as c9, 
            ref_9.c1 as c10
          from 
            jennifer_0 as ref_9
          where (select ttt from students3)
               LIKE
-- 777720504
 ref_9.c2) as subq_4
      on (subq_4.c4 |
-- 524133589
 subq_2.c0)
  where (subq_4.c6 &
-- 855636226
 (select ttt from students3)
        ) 
    or (subq_2.c4 MOD
-- 2016764524
 coalesce(case when null &&
-- 1330573317
 (select ttt from students3)
               then VALUES
-- 6555366
(
            subq_2.c13) else VALUES
-- 6555366
(
            subq_2.c13) end
          ,
        nullif(null,
          (select ttt from students3)
            )))
