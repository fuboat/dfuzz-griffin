WITH 
jennifer_0 AS (select  
    ref_0.student_id4 as c0
  from 
    students3 as ref_0
      inner join students3 as ref_1
          inner join students3 as ref_2
          on ((ref_1.student_id4 is NULL) 
              and (ref_2.ttt >=
-- 1340051498
 ref_2.xxxxxxxx))
        inner join (select  
              ref_3.student_id4 as c0, 
              ref_3.student_id4 as c1, 
              ref_3.xxxxxxxx as c2, 
              ref_3.student_id4 as c3, 
              ref_3.student_id4 as c4, 
              (select student_id2 from students)
                 as c5, 
              ref_3.ttt as c6
            from 
              students3 as ref_3
            where (ref_3.xxxxxxxx AND
-- 724241990
 ref_3.xxxxxxxx) 
              or (ref_3.student_id4 is not NULL)) as subq_0
        on (ref_1.xxxxxxxx &&
-- 456959710
 subq_0.c1)
      on (subq_0.c3 is not NULL)
  where (ref_0.student_id4 !=
-- 310094165
 case when ref_1.ttt !=
-- 2115555233
 ref_0.ttt then ref_2.ttt else ref_2.ttt end
        ) 
    and ((ref_2.ttt <>
-- 445810436
 ref_1.student_id4) 
      or (((1=1)) 
        or (ref_2.xxxxxxxx <>
-- 141056561
 subq_0.c1)))), 

jennifer_1 AS (select  
    8 as c0, 
    subq_1.c16 as c1, 
    nullif(subq_1.c1,
      subq_1.c10) as c2, 
    13 as c3, 
    case when subq_1.c5 <=
-- 545320585
 null then (select student_id from students)
         else (select student_id from students)
         end
       as c4
  from 
    (select  
          ref_4.student_id as c0, 
          ref_4.student_id3 as c1, 
          ref_4.student_id as c2, 
          ref_4.student_id3 as c3, 
          ref_4.student_id3 as c4, 
          (select xxxxxxxx from students3)
             as c5, 
          ref_4.student_id2 as c6, 
          ref_4.student_id as c7, 
          ref_4.student_id as c8, 
          ref_4.student_id as c9, 
          ref_4.student_id as c10, 
          (select student_id from students)
             as c11, 
          ref_4.student_id as c12, 
          ref_4.student_id3 as c13, 
          ref_4.student_id2 as c14, 
          (select student_id4 from students3)
             as c15, 
          ref_4.student_id2 as c16, 
          ref_4.student_id3 as c17
        from 
          students as ref_4
        where EXISTS (
          select  
              ref_4.student_id as c0, 
              ref_4.student_id3 as c1, 
              ref_5.student_id as c2, 
              ref_5.student_id2 as c3, 
              ref_4.student_id3 as c4, 
              ref_4.student_id as c5
            from 
              students as ref_5
            where EXISTS (
              select  
                  ref_4.student_id as c0, 
                  ref_6.xxxxxxxx as c1, 
                  ref_4.student_id3 as c2, 
                  ref_5.student_id3 as c3, 
                  ref_4.student_id as c4, 
                  ref_4.student_id2 as c5, 
                  ref_4.student_id3 as c6
                from 
                  students3 as ref_6
                where ref_6.xxxxxxxx %
-- 376291125
 ref_6.ttt))) as subq_1
  where ((1<>1)) 
    and (EXISTS (
      select  
          ref_7.student_id as c0, 
          17 as c1, 
          ref_7.student_id as c2, 
          (select student_id3 from students)
             as c3, 
          ref_7.student_id2 as c4, 
          subq_1.c7 as c5, 
          subq_1.c2 as c6, 
          subq_1.c4 as c7, 
          ref_7.student_id as c8, 
          ref_7.student_id2 as c9, 
          14 as c10
        from 
          students as ref_7
        where ref_7.student_id3 is not NULL)))
select  
    ref_9.student_id4 as c0
  from 
    students3 as ref_8
      right join students3 as ref_9
          left join jennifer_0 as ref_10
          on ((ref_9.xxxxxxxx LIKE
-- 1734415930
 ref_9.student_id4) 
              or (ref_9.ttt AND
-- 789797141
 41))
        left join jennifer_1 as ref_11
        on (ref_11.c3 %
-- 1802148194
 ref_9.student_id4)
      on (ref_8.xxxxxxxx = ref_9.xxxxxxxx )
  where VALUES
-- 1651701462
(
      ref_9.ttt) >=
-- 1832237385
 case when ref_9.xxxxxxxx &
-- 1703387973
 ref_9.xxxxxxxx then case when (1<>1) then ref_8.xxxxxxxx else ref_8.xxxxxxxx end
         else case when (1<>1) then ref_8.xxxxxxxx else ref_8.xxxxxxxx end
         end
      
