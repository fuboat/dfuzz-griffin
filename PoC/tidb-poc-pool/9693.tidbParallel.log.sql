WITH 
jennifer_0 AS (select  
    ref_1.student_id as c0, 
    (select student_id2 from students)
       as c1
  from 
    students3 as ref_0
      left join students as ref_1
      on ((ref_0.xxxxxxxx LIKE
-- 248573965
 ref_1.student_id2) 
          and ((select ttt from students3)
               |
-- 620044208
 ref_0.xxxxxxxx))
  where (((1=1)) 
      and (ref_0.xxxxxxxx ^
-- 517574168
 case when EXISTS (
            select  
                ref_2.student_id2 as c0, 
                ref_3.student_id as c1, 
                ref_0.xxxxxxxx as c2
              from 
                students as ref_2
                  inner join students as ref_3
                  on (ref_3.student_id is not NULL)
              where (1=1)) then (select ttt from students3)
             else (select ttt from students3)
             end
          )) 
    or (VALUES
-- 103764399
(
        ref_0.xxxxxxxx) XOR
-- 1396861354
 ref_1.student_id3))
select  
    subq_0.c7 as c0, 
    subq_0.c12 as c1, 
    65 as c2, 
    subq_0.c8 as c3
  from 
    (select  
          (select student_id2 from students)
             as c0, 
          ref_4.ttt as c1, 
          ref_6.c0 as c2, 
          ref_4.ttt as c3, 
          ref_4.ttt as c4, 
          ref_5.xxxxxxxx as c5, 
          ref_6.c0 as c6, 
          ref_5.xxxxxxxx as c7, 
          ref_4.xxxxxxxx as c8, 
          ref_6.c1 as c9, 
          ref_5.ttt as c10, 
          (select student_id3 from students)
             as c11, 
          (select student_id from students)
             as c12, 
          ref_6.c1 as c13, 
          17 as c14, 
          case when ref_6.c0 *
-- 841548634
 ref_4.xxxxxxxx then ref_5.student_id4 else ref_5.student_id4 end
             as c15, 
          ref_4.ttt as c16, 
          (select student_id from students)
             as c17, 
          53 as c18, 
          ref_5.ttt as c19, 
          63 as c20
        from 
          students3 as ref_4
            inner join students3 as ref_5
              inner join jennifer_0 as ref_6
              on (ref_5.ttt <
-- 1362332345
 ref_5.xxxxxxxx)
            on (ref_4.xxxxxxxx MOD
-- 1869050415
 ref_4.ttt)
        where (1=1)) as subq_0
  where subq_0.c5 is NULL
