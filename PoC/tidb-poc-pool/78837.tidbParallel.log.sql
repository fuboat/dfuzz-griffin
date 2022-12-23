WITH 
jennifer_0 AS (select  
    subq_0.c5 as c0, 
    POW
-- 2042106956
(
      ref_2.student_id2,
      subq_0.c5) as c1, 
    subq_1.c1 as c2, 
    ref_2.student_id3 as c3, 
    subq_0.c7 as c4, 
    ref_2.student_id2 as c5, 
    ref_2.student_id3 as c6, 
    subq_1.c1 as c7, 
    case when (select student_id from students)
           *
-- 1231192379
 coalesce(subq_0.c3,
          ref_2.student_id3) then subq_0.c5 else subq_0.c5 end
       as c8, 
    subq_1.c1 as c9, 
    ref_2.student_id as c10, 
    subq_1.c0 as c11, 
    subq_0.c2 as c12, 
    subq_1.c0 as c13
  from 
    (select  
            (select student_id4 from students3)
               as c0, 
            99 as c1, 
            ref_0.xxxxxxxx as c2, 
            ref_0.student_id4 as c3, 
            ref_0.ttt as c4, 
            ref_0.xxxxxxxx as c5, 
            ref_0.ttt as c6, 
            ref_0.ttt as c7, 
            ref_0.xxxxxxxx as c8
          from 
            students3 as ref_0
          where EXISTS (
            select  
                ref_1.student_id as c0, 
                (select student_id2 from students)
                   as c1, 
                ref_1.student_id2 as c2, 
                ref_1.student_id as c3, 
                ref_0.xxxxxxxx as c4, 
                ref_1.student_id as c5, 
                ref_0.ttt as c6, 
                42 as c7, 
                ref_0.student_id4 as c8
              from 
                students as ref_1
              where ref_0.ttt is not NULL)) as subq_0
      left join students as ref_2
        right join (select  
              ref_3.student_id3 as c0, 
              ref_3.student_id as c1
            from 
              students as ref_3
            where ref_3.student_id3 is NULL) as subq_1
        on ((select xxxxxxxx from students3)
               &
-- 855636226
 (select ttt from students3)
              )
      on ((1<>1))
  where subq_0.c7 is not NULL), 

jennifer_1 AS (select  
    case when subq_2.c3 %
-- 511702305
 FIELD
-- 1950148346
(
          subq_2.c2,
          subq_2.c2) then (select student_id2 from students)
         else (select student_id2 from students)
         end
       as c0, 
    subq_2.c6 as c1
  from 
    (select  
          ref_5.student_id2 as c0, 
          ref_5.student_id3 as c1, 
          ref_4.xxxxxxxx as c2, 
          ref_4.xxxxxxxx as c3, 
          ref_5.student_id3 as c4, 
          ref_5.student_id3 as c5, 
          ref_4.xxxxxxxx as c6
        from 
          students3 as ref_4
            right join students as ref_5
            on (ref_4.xxxxxxxx *
-- 350322227
 ref_4.xxxxxxxx)
        where ref_5.student_id3 %
-- 412776091
 ref_4.student_id4) as subq_2
  where nullif((select ttt from students3)
        ,
      (select ttt from students3)
        ) LIKE
-- 1543755629
 subq_2.c2), 

jennifer_2 AS (select  
    case when ((1=1)) 
        or (((select ttt from students3)
               XOR
-- 941804289
 (select xxxxxxxx from students3)
              ) 
          or (ref_6.student_id3 =
-- 1065311705
 (select ttt from students3)
              )) then 22 else 22 end
       as c0
  from 
    students as ref_6
  where case when (1<>1) then null else null end
       <>
-- 2058657199
 (select ttt from students3)
      )
select  
    ref_7.c2 as c0, 
    ref_8.c12 as c1, 
    ref_9.xxxxxxxx as c2, 
    (select student_id3 from students)
       as c3
  from 
    jennifer_0 as ref_7
      inner join jennifer_0 as ref_8
          right join students3 as ref_9
          on (ref_9.ttt is not NULL)
        right join jennifer_2 as ref_10
        on (((ref_10.c0 >
-- 1682085273
 ref_8.c6) 
              and ((ref_8.c0 ^
-- 333582338
 ref_8.c12) 
                or (ref_8.c13 is NULL))) 
            and ((((1=1)) 
                and (ref_8.c11 %
-- 137806862
 ref_8.c8)) 
              or ((ref_9.xxxxxxxx /
-- 1395235128
 ref_9.xxxxxxxx) 
                or ((1<>1)))))
      on (ref_7.c8 ||
-- 217871137
 case when (1<>1) then ref_10.c0 else ref_10.c0 end
            )
  where VALUES
-- 336428585
(
      ref_8.c4) |
-- 345367818
 ref_8.c12
