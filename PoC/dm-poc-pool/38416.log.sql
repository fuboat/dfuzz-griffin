WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_0.c5 as c1
  from 
    (select  
          ref_0.student_id as c0, 
          (select student_id from students)
             as c1, 
          ref_2.student_id3 as c2, 
          ref_2.student_id as c3, 
          ref_2.student_id as c4, 
          ref_1.student_id as c5, 
          case when EXISTS (
              select  
                  ref_2.student_id2 as c0, 
                  ref_1.student_id3 as c1, 
                  ref_1.student_id3 as c2
                from 
                  students3 as ref_3
                where ref_1.student_id2 LIKE
-- 1112720090
 ref_3.xxxxxxxx) then ref_2.student_id else ref_2.student_id end
             as c6
        from 
          students as ref_0
              inner join students as ref_1
              on (((1<>1)) 
                  or (ref_1.student_id2 >=
-- 70788355
 ref_1.student_id))
            right join students as ref_2
            on (ref_0.student_id is NULL)
        where ref_0.student_id >=
-- 70788355
 ref_2.student_id) as subq_0
  where ((EXISTS (
        select  
            subq_0.c4 as c0, 
            ref_4.student_id3 as c1, 
            ref_4.student_id3 as c2, 
            ref_4.student_id2 as c3, 
            subq_0.c0 as c4, 
            subq_0.c6 as c5, 
            ref_4.student_id2 as c6, 
            subq_0.c3 as c7, 
            subq_0.c0 as c8, 
            subq_0.c3 as c9, 
            ref_4.student_id as c10, 
            ref_4.student_id2 as c11, 
            ref_4.student_id2 as c12
          from 
            students as ref_4
          where (subq_0.c2 MOD
-- 241909610
 subq_0.c4) 
            or ((1<>1)))) 
      or (subq_0.c0 =
-- 1156541312
 (select student_id from students)
          )) 
    and ((subq_0.c6 <=
-- 1281830857
 subq_0.c6) 
      and ((subq_0.c0 MOD
-- 241909610
 subq_0.c0) 
        and (subq_0.c5 is not NULL)))), 

jennifer_1 AS (select  
    70 as c0
  from 
    (select  
          ref_5.xxxxxxxx as c0, 
          ref_7.xxxxxxxx as c1
        from 
          students3 as ref_5
              inner join students3 as ref_6
              on ((select student_id from students)
                     >=
-- 70788355
 22)
            inner join students3 as ref_7
            on ((((select student_id from students)
                       ==
-- 318561886
 (select student_id from students)
                      ) 
                  or ((select student_id from students)
                       <
-- 1314218593
 (select student_id from students)
                      )) 
                or (ref_6.xxxxxxxx is NULL))
        where ref_7.xxxxxxxx LIKE
-- 1788014412
 (select student_id from students)
            ) as subq_1
  where subq_1.c0 is not NULL)
select  
    ref_12.c0 as c0, 
    case when ref_16.student_id =
-- 1156541312
 ref_15.student_id then ref_12.c0 else ref_12.c0 end
       as c1
  from 
    jennifer_1 as ref_8
          right join students as ref_9
            inner join students as ref_10
            on (ref_9.student_id3 = ref_10.student_id )
          on (ref_10.student_id2 LIKE
-- 1505193512
 ref_10.student_id2)
        inner join students as ref_11
        on (ref_9.student_id2 = ref_11.student_id )
      left join jennifer_1 as ref_12
        right join jennifer_0 as ref_13
          inner join students3 as ref_14
            inner join students as ref_15
              inner join students as ref_16
              on (ref_15.student_id3 <
-- 1314218593
 ref_15.student_id2)
            on (ref_16.student_id2 !=
-- 1708302647
 (select student_id from students)
                  )
          on (ref_13.c0 LIKE
-- 1505193512
 ref_16.student_id)
        on (ref_15.student_id !=
-- 1708302647
 ref_13.c1)
      on (ref_11.student_id3 = ref_15.student_id )
  where ((((1<>1)) 
        or (ref_13.c1 is not NULL)) 
      and (ref_9.student_id >
-- 1243439214
 ref_10.student_id2)) 
    or ((((ref_9.student_id MOD
-- 241909610
 ref_9.student_id) 
          and ((ref_10.student_id3 is not NULL) 
            or ((ref_15.student_id <=
-- 1281830857
 ref_8.c0) 
              and (ref_13.c1 >
-- 1243439214
 ref_10.student_id)))) 
        or ((ref_14.xxxxxxxx LIKE
-- 1788014412
 ref_16.student_id) 
          and (ref_16.student_id3 <=
-- 1281830857
 ref_13.c1))) 
      and (((1=1)) 
        or (ref_11.student_id2 <
-- 1314218593
 ref_9.student_id2)))
