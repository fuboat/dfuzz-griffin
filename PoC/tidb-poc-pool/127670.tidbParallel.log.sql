WITH 
jennifer_0 AS (select  
    ref_0.student_id2 as c0, 
    (select student_id3 from students)
       as c1, 
    coalesce(subq_0.c0,
      subq_0.c0) as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4, 
    subq_0.c0 as c5, 
    subq_0.c0 as c6, 
    subq_0.c0 as c7, 
    subq_0.c0 as c8, 
    10 as c9, 
    case when null <>
-- 1245041636
 ref_0.student_id2 then subq_0.c0 else subq_0.c0 end
       as c10, 
    case when subq_0.c0 >
-- 840764704
 null then subq_0.c0 else subq_0.c0 end
       as c11, 
    ref_0.student_id3 as c12, 
    ref_0.student_id3 as c13, 
    case when ref_0.student_id3 is not NULL then ref_0.student_id2 else ref_0.student_id2 end
       as c14, 
    case when (subq_0.c0 MOD
-- 812135661
 null) 
        or ((EXISTS (
            select  
                ref_2.student_id2 as c0, 
                subq_0.c0 as c1, 
                35 as c2, 
                ref_0.student_id2 as c3, 
                subq_0.c0 as c4, 
                ref_0.student_id2 as c5
              from 
                students as ref_2
              where subq_0.c0 %
-- 1930325509
 null)) 
          or (EXISTS (
            select  
                subq_0.c0 as c0, 
                subq_0.c0 as c1, 
                ref_0.student_id2 as c2
              from 
                students as ref_3
                  inner join students3 as ref_4
                  on ((1=1))
              where subq_0.c0 &
-- 360140678
 ref_3.student_id2))) then ref_0.student_id2 else ref_0.student_id2 end
       as c15
  from 
    students as ref_0
      left join (select  
            ref_1.ttt as c0
          from 
            students3 as ref_1
          where (1=1)) as subq_0
      on ((ref_0.student_id3 &
-- 2138356941
 (select xxxxxxxx from students3)
              ) 
          or (subq_0.c0 &
-- 360140678
 ref_0.student_id2))
  where nullif(LAST_INSERT_ID
-- 110964399
(
        subq_0.c0),
      case when subq_0.c0 XOR
-- 329753514
 subq_0.c0 then coalesce(null,
          (select xxxxxxxx from students3)
            ) else coalesce(null,
          (select xxxxxxxx from students3)
            ) end
        ) =
-- 250799163
 ref_0.student_id2)
select  
    ref_7.c4 as c0
  from 
    students3 as ref_5
        inner join (select  
              ref_6.c11 as c0
            from 
              jennifer_0 as ref_6
            where ref_6.c12 |
-- 1544378032
 60) as subq_1
        on (ref_5.xxxxxxxx /
-- 1090313984
 ref_5.ttt)
      right join jennifer_0 as ref_7
      on (subq_1.c0 LIKE
-- 1159079237
 ref_7.c1)
  where ref_5.xxxxxxxx >
-- 445173738
 case when (YEARWEEK
-- 996951380
(
            ref_7.c1,
            ref_7.c3) <
-- 966482116
 ref_7.c1) 
        and (ref_7.c14 *
-- 297265269
 ref_5.xxxxxxxx) then ref_7.c7 else ref_7.c7 end
      
