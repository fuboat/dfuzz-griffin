WITH 
jennifer_0 AS (select  
    (select xxxxxxxx from students3)
       as c0, 
    subq_0.c8 as c1, 
    subq_0.c7 as c2, 
    subq_0.c6 as c3, 
    subq_0.c8 as c4, 
    subq_0.c3 as c5, 
    subq_0.c6 as c6, 
    subq_0.c0 as c7, 
    subq_0.c8 as c8, 
    subq_0.c4 as c9, 
    subq_0.c4 as c10, 
    subq_0.c0 as c11, 
    cast(coalesce(cast(nullif(subq_0.c4,
        subq_0.c4) as INT),
      subq_0.c7) as INT) as c12
  from 
    (select  
          51 as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id3 as c3, 
          39 as c4, 
          ref_0.student_id as c5, 
          63 as c6, 
          ref_0.student_id as c7, 
          ref_0.student_id3 as c8
        from 
          students as ref_0
        where ref_0.student_id ==
-- 646485962
 ref_0.student_id2) as subq_0
  where case when subq_0.c4 <>
-- 1751550243
 subq_0.c1 then subq_0.c1 else subq_0.c1 end
       LIKE
-- 1024314741
 subq_0.c4), 

jennifer_1 AS (select  
    subq_1.c4 as c0, 
    subq_1.c7 as c1, 
    subq_1.c7 as c2, 
    subq_1.c3 as c3, 
    subq_1.c9 as c4
  from 
    (select  
          case when (EXISTS (
                select  
                    ref_1.student_id2 as c0
                  from 
                    students3 as ref_2
                  where (ref_1.student_id is NULL) 
                    or (ref_1.student_id2 <>
-- 1751550243
 ref_1.student_id))) 
              or (EXISTS (
                select  
                    ref_3.student_id2 as c0
                  from 
                    students as ref_3
                  where (select xxxxxxxx from students3)
                       LIKE
-- 2132229526
 ref_1.student_id)) then ref_1.student_id3 else ref_1.student_id3 end
             as c0, 
          ref_1.student_id3 as c1, 
          67 as c2, 
          ref_1.student_id2 as c3, 
          ref_1.student_id2 as c4, 
          ref_1.student_id as c5, 
          19 as c6, 
          ref_1.student_id as c7, 
          ref_1.student_id as c8, 
          ref_1.student_id2 as c9, 
          ref_1.student_id2 as c10
        from 
          students as ref_1
        where ref_1.student_id >=
-- 1021672812
 ref_1.student_id) as subq_1
  where cast(nullif(HOUR
-- 821145039
(
        cast(case when (subq_1.c0 !=
-- 777200622
 subq_1.c10) 
            and (((33 is NULL) 
                or ((select student_id from students)
                     MOD
-- 1670897216
 subq_1.c9)) 
              and ((EXISTS (
                  select  
                      subq_1.c6 as c0, 
                      88 as c1, 
                      subq_1.c3 as c2, 
                      subq_1.c0 as c3, 
                      subq_1.c10 as c4, 
                      ref_4.xxxxxxxx as c5, 
                      subq_1.c6 as c6
                    from 
                      students3 as ref_4
                    where subq_1.c10 <
-- 541624262
 subq_1.c10)) 
                or ((1<>1)))) then subq_1.c5 else subq_1.c5 end
           as INT)),
      cast(coalesce(91,
        subq_1.c6) as INT)) as INT) <=
-- 867561160
 subq_1.c6), 

jennifer_2 AS (select  
    subq_2.c0 as c0, 
    case when EXISTS (
        select  
            subq_2.c1 as c0, 
            subq_2.c1 as c1, 
            subq_2.c1 as c2, 
            subq_2.c0 as c3, 
            ref_7.xxxxxxxx as c4, 
            ref_7.xxxxxxxx as c5, 
            ref_7.xxxxxxxx as c6, 
            ref_7.xxxxxxxx as c7, 
            subq_2.c1 as c8, 
            subq_2.c0 as c9, 
            subq_2.c0 as c10, 
            ref_7.xxxxxxxx as c11, 
            subq_2.c0 as c12, 
            subq_2.c1 as c13, 
            subq_2.c0 as c14, 
            ref_7.xxxxxxxx as c15, 
            ref_7.xxxxxxxx as c16, 
            ref_7.xxxxxxxx as c17, 
            subq_2.c0 as c18, 
            ref_7.xxxxxxxx as c19, 
            ref_7.xxxxxxxx as c20, 
            ref_7.xxxxxxxx as c21, 
            ref_7.xxxxxxxx as c22, 
            ref_7.xxxxxxxx as c23, 
            subq_2.c1 as c24, 
            subq_2.c0 as c25, 
            subq_2.c1 as c26, 
            subq_2.c1 as c27, 
            ref_7.xxxxxxxx as c28, 
            ref_7.xxxxxxxx as c29, 
            subq_2.c0 as c30
          from 
            students3 as ref_7
          where ref_7.xxxxxxxx LIKE
-- 2132229526
 subq_2.c1) then subq_2.c0 else subq_2.c0 end
       as c1
  from 
    (select  
          (select student_id3 from students)
             as c0, 
          ref_6.student_id2 as c1
        from 
          students3 as ref_5
            right join students as ref_6
            on ((1=1))
        where (ref_6.student_id =
-- 1868567455
 ref_6.student_id2) 
          or ((ref_6.student_id =
-- 1868567455
 28) 
            or ((1<>1)))) as subq_2
  where subq_2.c1 <=
-- 867561160
 subq_2.c0)
select  
    ref_10.xxxxxxxx as c0, 
    ref_10.xxxxxxxx as c1, 
    ref_10.xxxxxxxx as c2, 
    ref_11.student_id2 as c3, 
    ref_8.c1 as c4, 
    ref_10.xxxxxxxx as c5
  from 
    jennifer_2 as ref_8
        left join jennifer_1 as ref_9
          inner join students3 as ref_10
          on (ref_9.c2 LIKE
-- 1081479581
 ref_10.xxxxxxxx)
        on (ref_9.c0 <>
-- 1751550243
 44)
      inner join students as ref_11
      on (((ref_11.student_id3 =
-- 1868567455
 ref_9.c3) 
            or ((ref_11.student_id3 is not NULL) 
              or (ref_11.student_id2 is NULL))) 
          or (ref_8.c0 =
-- 1868567455
 ref_9.c1))
  where (1<>1)
