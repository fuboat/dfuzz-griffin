WITH 
jennifer_0 AS (select  
    72 as c0, 
    ref_0.xxxxxxxx as c1, 
    ref_1.ttt as c2
  from 
    students3 as ref_0
      left join students3 as ref_1
      on ((ref_1.ttt &&
-- 282796385
 ref_0.xxxxxxxx) 
          or (ref_1.ttt MOD
-- 1132815381
 ref_1.student_id4))
  where case when ref_1.ttt is NULL then VALUES
-- 1666161465
(
        ref_1.xxxxxxxx) else VALUES
-- 1666161465
(
        ref_1.xxxxxxxx) end
       &
-- 1085280757
 ref_1.ttt), 

jennifer_1 AS (select  
    case when (select xxxxxxxx from students3)
           MOD
-- 1093637714
 subq_0.c3 then subq_0.c1 else subq_0.c1 end
       as c0, 
    subq_0.c6 as c1
  from 
    (select  
          ref_3.student_id as c0, 
          ref_2.student_id3 as c1, 
          (select student_id3 from students)
             as c2, 
          ref_6.ttt as c3, 
          ref_5.student_id2 as c4, 
          ref_6.xxxxxxxx as c5, 
          ref_6.student_id4 as c6
        from 
          students as ref_2
            inner join students as ref_3
              inner join students3 as ref_4
                left join students as ref_5
                  right join students3 as ref_6
                  on (ref_6.ttt >
-- 444278946
 ref_6.xxxxxxxx)
                on (ref_4.ttt *
-- 937363194
 ref_4.xxxxxxxx)
              on (ref_4.ttt is NULL)
            on (ref_4.ttt AND
-- 2097146602
 ref_2.student_id3)
        where ref_6.student_id4 is NULL) as subq_0
  where subq_0.c4 !=
-- 643434610
 case when subq_0.c6 !=
-- 934215677
 subq_0.c5 then subq_0.c3 else subq_0.c3 end
      )
select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3, 
    subq_1.c0 as c4, 
    93 as c5, 
    subq_1.c0 as c6
  from 
    (select  
          ref_9.c0 as c0
        from 
          jennifer_0 as ref_7
              inner join students3 as ref_8
              on (ref_8.ttt %
-- 788193961
 ref_8.student_id4)
            right join jennifer_1 as ref_9
            on ((1=1))
        where ref_7.c2 is not NULL) as subq_1
  where ((select xxxxxxxx from students3)
         %
-- 1549708776
 null) 
    or (case when EXISTS (
          select  
              (select student_id2 from students)
                 as c0, 
              ref_10.ttt as c1
            from 
              students3 as ref_10
            where EXISTS (
              select  
                  ref_11.xxxxxxxx as c0, 
                  ref_11.student_id4 as c1
                from 
                  students3 as ref_11
                where subq_1.c0 >
-- 1629387908
 ref_10.xxxxxxxx)) then (select ttt from students3)
           else (select ttt from students3)
           end
         AND
-- 2097146602
 subq_1.c0)
