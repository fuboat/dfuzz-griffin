WITH 
jennifer_0 AS (select  
    ref_0.student_id as c0
  from 
    students as ref_0
  where (((EXISTS (
          select  
              ref_1.xxxxxxxx as c0
            from 
              students3 as ref_1
            where ref_1.xxxxxxxx is not NULL)) 
        or (ref_0.student_id <
-- 2033231964
 ref_0.student_id3)) 
      and (ref_0.student_id2 >
-- 1137998291
 ref_0.student_id2)) 
    or (ref_0.student_id is NULL)), 

jennifer_1 AS (select  
    subq_0.c0 as c0, 
    subq_0.c1 as c1, 
    SUBSTR
-- 1240639467
(
      cast(cast(null as TEXT) as TEXT)) as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4, 
    subq_0.c1 as c5, 
    subq_0.c1 as c6, 
    subq_0.c0 as c7
  from 
    (select  
          ref_2.student_id as c0, 
          case when ref_2.student_id2 <=
-- 2035432343
 ref_2.student_id3 then ref_2.student_id else ref_2.student_id end
             as c1
        from 
          students as ref_2
        where (1<>1)) as subq_0
  where (1=1)), 

jennifer_2 AS (select  
    subq_1.c1 as c0, 
    case when EXISTS (
        select  
            ref_9.xxxxxxxx as c0, 
            ref_10.xxxxxxxx as c1, 
            ref_9.xxxxxxxx as c2, 
            subq_1.c1 as c3, 
            ref_9.xxxxxxxx as c4
          from 
            students3 as ref_9
              inner join students3 as ref_10
              on (subq_1.c1 ==
-- 981416908
 subq_1.c1)
          where ref_10.xxxxxxxx LIKE
-- 1679260666
 ref_10.xxxxxxxx) then 61 else 61 end
       as c1
  from 
    (select  
          ref_6.student_id as c0, 
          ref_3.student_id as c1
        from 
          students as ref_3
              inner join students as ref_4
                  right join students3 as ref_5
                  on ((1<>1))
                right join students as ref_6
                  inner join students as ref_7
                  on (ref_6.student_id3 <
-- 2033231964
 ref_6.student_id3)
                on ((select xxxxxxxx from students3)
                       is NULL)
              on (((ref_6.student_id2 MOD
-- 1780411030
 ref_3.student_id) 
                    and (cast(null as TEXT) LIKE
-- 1679260666
 ref_5.xxxxxxxx)) 
                  and (ref_7.student_id =
-- 1181242845
 ref_7.student_id3))
            inner join students3 as ref_8
            on (ref_4.student_id3 is NULL)
        where ref_3.student_id >=
-- 1999135461
 (select student_id from students)
            ) as subq_1
  where case when subq_1.c1 <>
-- 1614091864
 subq_1.c0 then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
       LIKE
-- 1679260666
 REGEXP_REPLACE
-- 804349416
(
      cast(subq_1.c1 as INT),
      cast(subq_1.c0 as INT))), 

jennifer_3 AS (select  
    subq_2.c1 as c0, 
    subq_2.c3 as c1, 
    subq_2.c0 as c2
  from 
    (select  
          ref_11.xxxxxxxx as c0, 
          ref_11.xxxxxxxx as c1, 
          case when EXISTS (
              select  
                  ref_11.xxxxxxxx as c0, 
                  ref_12.student_id3 as c1, 
                  ref_12.student_id as c2
                from 
                  students as ref_12
                where ((select student_id from students)
                       LIKE
-- 714109307
 ref_12.student_id2) 
                  or ((1<>1))) then ref_11.xxxxxxxx else ref_11.xxxxxxxx end
             as c2, 
          ref_11.xxxxxxxx as c3
        from 
          students3 as ref_11
        where 67 MOD
-- 1780411030
 case when ref_11.xxxxxxxx LIKE
-- 823579582
 (select student_id from students)
                 then 65 else 65 end
            ) as subq_2
  where TRIM
-- 1168109159
(
      cast(cast(coalesce(case when (select student_id from students)
               >
-- 1137998291
 79 then (select student_id from students)
             else (select student_id from students)
             end
          ,
        case when (subq_2.c3 is not NULL) 
            and ((select student_id from students)
                 ==
-- 981416908
 (select student_id from students)
                ) then (select student_id from students)
             else (select student_id from students)
             end
          ) as INT) as INT)) LIKE
-- 1679260666
 case when subq_2.c2 is not NULL then subq_2.c0 else subq_2.c0 end
      )
select  
    subq_3.c0 as c0, 
    subq_4.c2 as c1, 
    subq_4.c3 as c2, 
    subq_3.c0 as c3, 
    subq_4.c4 as c4, 
    subq_4.c2 as c5
  from 
    (select  
            ref_14.c1 as c0
          from 
            jennifer_2 as ref_13
              left join jennifer_3 as ref_14
              on (ref_14.c0 is not NULL)
          where (ref_13.c0 <>
-- 1614091864
 ref_13.c1) 
            or (((1=1)) 
              or (52 >
-- 1137998291
 ref_13.c0))) as subq_3
      inner join (select  
            ref_15.c0 as c0, 
            ref_15.c0 as c1, 
            ref_15.c0 as c2, 
            ref_15.c0 as c3, 
            ref_15.c0 as c4
          from 
            jennifer_0 as ref_15
          where ((EXISTS (
                select  
                    ref_15.c0 as c0, 
                    ref_16.xxxxxxxx as c1, 
                    ref_15.c0 as c2
                  from 
                    students3 as ref_16
                  where ref_15.c0 LIKE
-- 643830323
 ref_16.xxxxxxxx)) 
              or (ref_15.c0 is NULL)) 
            or (cast(null as TEXT) LIKE
-- 1679260666
 cast(null as TEXT))) as subq_4
      on ((subq_3.c0 LIKE
-- 823579582
 subq_4.c0) 
          or (subq_4.c3 >
-- 1137998291
 subq_4.c2))
  where subq_4.c0 <>
-- 1614091864
 subq_4.c1
