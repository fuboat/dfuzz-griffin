WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0
  from 
    (select  
            ref_0.ttt as c0, 
            ref_0.student_id4 as c1
          from 
            students3 as ref_0
          where ref_0.ttt %
-- 1815368623
 (select ttt from students3)
              ) as subq_0
      inner join (select  
            ref_1.xxxxxxxx as c0, 
            ref_1.ttt as c1, 
            ref_1.student_id4 as c2, 
            (select student_id from students)
               as c3, 
            ref_1.xxxxxxxx as c4, 
            ref_1.student_id4 as c5, 
            ref_1.ttt as c6, 
            ref_1.student_id4 as c7, 
            ref_1.xxxxxxxx as c8, 
            ref_1.student_id4 as c9, 
            ref_1.student_id4 as c10, 
            ref_1.ttt as c11
          from 
            students3 as ref_1
          where ((1=1)) 
            and (ref_1.ttt MOD
-- 1053479870
 ref_1.student_id4)) as subq_1
      on (subq_0.c0 = subq_1.c1 )
  where subq_1.c5 |
-- 782183311
 subq_1.c7), 

jennifer_1 AS (select  
    ref_4.ttt as c0, 
    WEEKDAY
-- 788110663
(
      ref_5.student_id2) as c1, 
    ref_4.ttt as c2
  from 
    students3 as ref_2
        left join students3 as ref_3
        on (ref_2.xxxxxxxx &&
-- 1867299815
 ref_3.xxxxxxxx)
      inner join students3 as ref_4
        inner join students as ref_5
        on ((ref_4.ttt XOR
-- 132520821
 ref_4.xxxxxxxx) 
            or (ref_4.xxxxxxxx is not NULL))
      on ((ref_4.ttt is NULL) 
          or (ref_3.ttt <>
-- 1721446521
 ref_3.ttt))
  where (ref_2.ttt is NULL) 
    and (ref_5.student_id3 /
-- 841548634
 nullif(VALUES
-- 2012287537
(
          ref_4.xxxxxxxx),
        ref_3.ttt))), 

jennifer_2 AS (select  
    ref_7.student_id4 as c0, 
    ref_7.student_id4 as c1, 
    ref_6.student_id4 as c2, 
    ref_6.ttt as c3, 
    ref_7.student_id4 as c4
  from 
    students3 as ref_6
      inner join students3 as ref_7
      on (((1<>1)) 
          or ((select xxxxxxxx from students3)
               <>
-- 716909182
 ref_7.student_id4))
  where (1=1)), 

jennifer_3 AS (select  
    ref_8.student_id2 as c0, 
    ref_8.student_id2 as c1
  from 
    students as ref_8
  where ref_8.student_id2 <
-- 1199889327
 ref_8.student_id)
select  
    ref_9.c0 as c0, 
    UUID_TO_BIN
-- 348598639
(
      case when (1=1) then coalesce(null,
          (select xxxxxxxx from students3)
            ) else coalesce(null,
          (select xxxxxxxx from students3)
            ) end
        ,
      (select student_id4 from students3)
        ) as c1, 
    ref_9.c1 as c2, 
    ref_9.c1 as c3, 
    ref_9.c4 as c4, 
    ref_9.c1 as c5, 
    ref_9.c1 as c6, 
    54 as c7, 
    ref_9.c0 as c8, 
    ref_9.c2 as c9, 
    ref_9.c2 as c10, 
    ref_9.c3 as c11, 
    ref_9.c0 as c12, 
    ref_9.c1 as c13, 
    ref_9.c0 as c14, 
    ref_9.c4 as c15, 
    (select student_id from students)
       as c16, 
    ref_9.c4 as c17, 
    ref_9.c0 as c18, 
    ref_9.c4 as c19, 
    ref_9.c1 as c20, 
    ref_9.c1 as c21, 
    ref_9.c4 as c22
  from 
    jennifer_2 as ref_9
  where coalesce(case when 89 ^
-- 1544378032
 null then case when (ref_9.c3 ||
-- 579159539
 (select student_id from students)
                ) 
            and (((select xxxxxxxx from students3)
                   LIKE
-- 2145683577
 ref_9.c3) 
              or (((((ref_9.c3 /
-- 1213240857
 ref_9.c0) 
                      and ((1=1))) 
                    or (EXISTS (
                      select  
                          ref_9.c3 as c0
                        from 
                          jennifer_3 as ref_10
                        where (1=1)))) 
                  and (ref_9.c3 %
-- 1788335888
 ref_9.c2)) 
                and ((((1<>1)) 
                    and ((1=1))) 
                  and (ref_9.c4 &&
-- 1075762849
 null)))) then null else null end
           else case when (ref_9.c3 ||
-- 579159539
 (select student_id from students)
                ) 
            and (((select xxxxxxxx from students3)
                   LIKE
-- 2145683577
 ref_9.c3) 
              or (((((ref_9.c3 /
-- 1213240857
 ref_9.c0) 
                      and ((1=1))) 
                    or (EXISTS (
                      select  
                          ref_9.c3 as c0
                        from 
                          jennifer_3 as ref_10
                        where (1=1)))) 
                  and (ref_9.c3 %
-- 1788335888
 ref_9.c2)) 
                and ((((1<>1)) 
                    and ((1=1))) 
                  and (ref_9.c4 &&
-- 1075762849
 null)))) then null else null end
           end
        ,
      (select xxxxxxxx from students3)
        ) <
-- 195197077
 case when EXISTS (
        select  
            ref_11.c2 as c0, 
            ref_9.c2 as c1
          from 
            jennifer_1 as ref_11
              right join students3 as ref_12
              on ((ref_12.xxxxxxxx is NULL) 
                  or ((1<>1)))
          where ref_11.c0 XOR
-- 1434471058
 ref_12.ttt) then ref_9.c3 else ref_9.c3 end
      
