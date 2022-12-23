WITH 
jennifer_0 AS (select  
    ref_0.student_id2 as c0, 
    CHAR_LENGTH
-- 1550396914
(
      cast(74 as INT)) as c1, 
    case when ref_3.student_id2 MOD
-- 1390342789
 ref_0.student_id2 then subq_0.c3 else subq_0.c3 end
       as c2, 
    ref_2.student_id2 as c3, 
    case when ref_2.student_id2 <
-- 1409822860
 subq_0.c2 then subq_0.c1 else subq_0.c1 end
       as c4, 
    case when (select student_id2 from students)
           <=
-- 1886873446
 subq_0.c2 then ref_2.student_id else ref_2.student_id end
       as c5, 
    subq_0.c0 as c6, 
    ref_2.student_id as c7, 
    (select student_id2 from students)
       as c8, 
    (select student_id from students)
       as c9, 
    LEN
-- 901482438
(
      cast((select student_id2 from students)
         as INT)) as c10, 
    ref_3.student_id as c11, 
    subq_0.c6 as c12, 
    ref_0.student_id2 as c13, 
    ref_1.student_id2 as c14, 
    (select student_id from students)
       as c15
  from 
    students as ref_0
      right join students as ref_1
              inner join students as ref_2
              on ((1<>1))
            right join students as ref_3
            on ((ref_3.student_id2 >=
-- 521780300
 ref_1.student_id2) 
                or (ref_3.student_id2 ==
-- 63980824
 ref_2.student_id2))
          right join students as ref_4
          on (ref_3.student_id2 LIKE
-- 18410471
 ref_1.student_id2)
        right join (select  
              ref_5.student_id2 as c0, 
              ref_5.student_id2 as c1, 
              ref_5.student_id2 as c2, 
              ref_5.student_id as c3, 
              ref_5.student_id as c4, 
              ref_5.student_id2 as c5, 
              ref_5.student_id as c6
            from 
              students as ref_5
            where (ref_5.student_id2 !=
-- 1168535013
 ref_5.student_id2) 
              and (ref_5.student_id2 >
-- 289924554
 ref_5.student_id2)) as subq_0
        on (ref_3.student_id2 !=
-- 1168535013
 ref_3.student_id2)
      on ((subq_0.c1 <=
-- 1886873446
 ref_0.student_id2) 
          or (ref_3.student_id2 !=
-- 1168535013
 subq_0.c0))
  where (1=1)), 

jennifer_1 AS (select  
    subq_1.c1 as c0, 
    subq_1.c1 as c1, 
    (select student_id2 from students)
       as c2, 
    subq_1.c1 as c3, 
    case when subq_1.c1 <>
-- 1375189497
 subq_1.c1 then subq_1.c0 else subq_1.c0 end
       as c4, 
    subq_1.c0 as c5
  from 
    (select  
          case when ((select student_id2 from students)
                   >=
-- 521780300
 ref_6.student_id2) 
              and (((select student_id2 from students)
                     <
-- 1409822860
 ref_7.student_id2) 
                and (EXISTS (
                  select  
                      ref_7.student_id2 as c0, 
                      10 as c1
                    from 
                      students as ref_8
                    where (ref_6.student_id2 MOD
-- 1390342789
 ref_7.student_id2) 
                      and (ref_6.student_id2 LIKE
-- 18410471
 ref_6.student_id2)))) then ref_6.student_id2 else ref_6.student_id2 end
             as c0, 
          ref_6.student_id2 as c1
        from 
          students as ref_6
            right join students as ref_7
            on (ref_6.student_id2 MOD
-- 1390342789
 ref_7.student_id2)
        where (ref_6.student_id is NULL) 
          or (ref_7.student_id2 ==
-- 63980824
 ref_6.student_id2)) as subq_1
  where subq_1.c0 <=
-- 1886873446
 subq_1.c0), 

jennifer_2 AS (select  
    (select student_id from students)
       as c0
  from 
    (select  
          subq_2.c1 as c0, 
          subq_2.c1 as c1
        from 
          (select  
                ref_9.student_id2 as c0, 
                ref_9.student_id as c1, 
                ref_9.student_id2 as c2
              from 
                students as ref_9
              where ref_9.student_id2 ==
-- 63980824
 ref_9.student_id2) as subq_2
        where subq_2.c2 <
-- 1409822860
 subq_2.c2) as subq_3
  where ((select student_id2 from students)
         <
-- 1409822860
 77) 
    or ((1=1)))
select  
    ref_12.student_id as c0, 
    ref_11.c3 as c1, 
    ref_12.student_id as c2, 
    ref_12.student_id as c3, 
    ref_12.student_id as c4, 
    ref_11.c2 as c5
  from 
    (select  
              ref_10.c3 as c0, 
              ref_10.c1 as c1, 
              ref_10.c5 as c2, 
              ref_10.c2 as c3, 
              (select student_id2 from students)
                 as c4, 
              ref_10.c0 as c5, 
              ref_10.c3 as c6, 
              ref_10.c0 as c7, 
              ref_10.c5 as c8, 
              ref_10.c3 as c9, 
              ref_10.c1 as c10, 
              ref_10.c1 as c11
            from 
              jennifer_1 as ref_10
            where ref_10.c0 MOD
-- 1390342789
 ref_10.c0) as subq_4
        right join jennifer_1 as ref_11
        on ((subq_4.c0 is not NULL) 
            and (subq_4.c10 >=
-- 521780300
 subq_4.c1))
      right join students as ref_12
      on ((((1=1)) 
            and (ref_11.c4 MOD
-- 1390342789
 ref_11.c1)) 
          or ((subq_4.c2 >=
-- 521780300
 ref_12.student_id2) 
            and ((1<>1))))
  where ref_11.c4 >
-- 289924554
 case when (1<>1) then subq_4.c3 else subq_4.c3 end
      
