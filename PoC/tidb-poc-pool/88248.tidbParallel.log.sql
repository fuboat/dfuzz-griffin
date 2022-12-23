WITH 
jennifer_0 AS (select  
    nullif(case when (subq_1.c2 is NULL) 
          or (subq_2.c5 <=
-- 559412924
 ref_2.student_id4) then (select student_id from students)
           else (select student_id from students)
           end
        ,
      case when ref_1.student_id4 AND
-- 624549797
 ref_6.student_id3 then DAY
-- 493886463
(
          null) else DAY
-- 493886463
(
          null) end
        ) as c0
  from 
    students3 as ref_0
            right join students3 as ref_1
            on ((ref_1.xxxxxxxx MOD
-- 1866000081
 ref_1.student_id4) 
                or ((1=1)))
          inner join students3 as ref_2
          on (((1=1)) 
              or (ref_1.ttt is not NULL))
        left join (select  
              ref_3.student_id3 as c0
            from 
              students as ref_3
                inner join students as ref_4
                  right join students3 as ref_5
                  on (ref_5.xxxxxxxx <>
-- 638422090
 ref_4.student_id2)
                on (ref_5.ttt LIKE
-- 31308902
 ref_5.xxxxxxxx)
            where ref_5.xxxxxxxx &&
-- 1610120709
 ref_5.student_id4) as subq_0
        on ((1=1))
      left join students as ref_6
          right join (select  
                ref_7.ttt as c0, 
                ref_7.student_id4 as c1, 
                ref_7.xxxxxxxx as c2, 
                ref_7.ttt as c3, 
                ref_7.student_id4 as c4, 
                ref_7.student_id4 as c5
              from 
                students3 as ref_7
              where ref_7.student_id4 LIKE
-- 1974806403
 ref_7.student_id4) as subq_1
          on (subq_1.c4 &
-- 1918502651
 subq_1.c2)
        right join (select  
              ref_8.xxxxxxxx as c0, 
              ref_8.student_id4 as c1, 
              ref_8.xxxxxxxx as c2, 
              ref_8.ttt as c3, 
              86 as c4, 
              ref_8.xxxxxxxx as c5, 
              ref_8.student_id4 as c6, 
              ref_8.xxxxxxxx as c7, 
              ref_8.student_id4 as c8, 
              ref_8.student_id4 as c9, 
              ref_8.xxxxxxxx as c10, 
              (select student_id3 from students)
                 as c11
            from 
              students3 as ref_8
            where (1<>1)) as subq_2
        on (ref_6.student_id = subq_2.c1 )
      on (ref_0.student_id4 is not NULL)
  where (1<>1)), 

jennifer_1 AS (select  
    subq_3.c0 as c0, 
    subq_3.c0 as c1
  from 
    (select  
          ref_9.ttt as c0, 
          38 as c1
        from 
          students3 as ref_9
        where (ref_9.xxxxxxxx !=
-- 278722862
 ref_9.student_id4) 
          and ((EXISTS (
              select  
                  ref_10.student_id as c0, 
                  ref_10.student_id as c1, 
                  ref_10.student_id as c2, 
                  (select student_id2 from students)
                     as c3, 
                  ref_9.xxxxxxxx as c4, 
                  ref_10.student_id as c5, 
                  ref_10.student_id2 as c6, 
                  ref_9.ttt as c7, 
                  ref_10.student_id as c8, 
                  ref_9.xxxxxxxx as c9, 
                  ref_9.ttt as c10, 
                  ref_9.xxxxxxxx as c11, 
                  ref_9.student_id4 as c12, 
                  ref_10.student_id3 as c13
                from 
                  students as ref_10
                where 100 >
-- 1111783898
 ref_9.xxxxxxxx)) 
            and (ref_9.ttt >
-- 1307565984
 ref_9.ttt))) as subq_3
  where (subq_3.c1 is NULL) 
    or (subq_3.c1 MOD
-- 672655340
 subq_3.c1))
select  
    subq_4.c0 as c0
  from 
    (select  
          ref_12.student_id2 as c0, 
          (select student_id3 from students)
             as c1
        from 
          jennifer_1 as ref_11
            right join students as ref_12
            on (ref_11.c1 <>
-- 7684930
 null)
        where (ref_12.student_id2 =
-- 1555319301
 ref_12.student_id) 
          and ((1=1))) as subq_4
  where right
-- 2040910276
(
      nullif(case when subq_4.c1 >=
-- 282828202
 null then ACOS
-- 1941727088
(
            (select ttt from students3)
              ) else ACOS
-- 1941727088
(
            (select ttt from students3)
              ) end
          ,
        case when (1<>1) then VALUES
-- 761267672
(
            subq_4.c1) else VALUES
-- 761267672
(
            subq_4.c1) end
          ),
      (select xxxxxxxx from students3)
        ) |
-- 40610537
 (select xxxxxxxx from students3)
      
