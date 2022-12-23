WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0
  from 
    (select  
          50 as c0, 
          ref_0.student_id3 as c1, 
          (select student_id2 from students)
             as c2, 
          ref_0.student_id as c3
        from 
          students as ref_0
        where EXISTS (
          select  
              ref_0.student_id3 as c0, 
              ref_1.ttt as c1, 
              ref_0.student_id2 as c2, 
              ref_1.ttt as c3, 
              (select student_id3 from students)
                 as c4
            from 
              students3 as ref_1
            where ref_1.ttt LIKE
-- 12895151
 ref_1.xxxxxxxx)) as subq_0
  where (select ttt from students3)
       <
-- 496987743
 json_object
-- 1179448499
(
      subq_0.c1,
      (select ttt from students3)
        ))
select  
    subq_1.c5 as c0, 
    ref_5.student_id2 as c1, 
    case when subq_3.c1 !=
-- 596516649
 subq_1.c10 then ref_5.student_id3 else ref_5.student_id3 end
       as c2
  from 
    (select  
              ref_2.xxxxxxxx as c0, 
              ref_2.student_id4 as c1, 
              ref_3.xxxxxxxx as c2, 
              ref_3.student_id4 as c3, 
              ref_2.xxxxxxxx as c4, 
              ref_3.xxxxxxxx as c5, 
              ref_3.student_id4 as c6, 
              ref_2.xxxxxxxx as c7, 
              ref_2.xxxxxxxx as c8, 
              ref_2.ttt as c9, 
              ref_2.xxxxxxxx as c10, 
              ref_2.xxxxxxxx as c11, 
              ref_3.student_id4 as c12, 
              ref_2.xxxxxxxx as c13, 
              ref_3.xxxxxxxx as c14
            from 
              students3 as ref_2
                right join students3 as ref_3
                on (ref_2.student_id4 >=
-- 950390868
 ref_2.ttt)
            where (1=1)) as subq_1
        left join (select  
                ref_4.student_id3 as c0, 
                ref_4.student_id as c1
              from 
                students as ref_4
              where (select ttt from students3)
                   |
-- 1655035325
 null) as subq_2
          left join students as ref_5
            inner join students as ref_6
              inner join students3 as ref_7
              on (ref_6.student_id = ref_7.student_id4 )
            on (ref_7.xxxxxxxx <
-- 1820388464
 ref_7.ttt)
          on (ref_5.student_id2 is not NULL)
        on ((1<>1))
      left join (select  
            ref_8.ttt as c0, 
            ref_8.ttt as c1, 
            ref_8.ttt as c2, 
            ref_8.student_id4 as c3, 
            (select ttt from students3)
               as c4
          from 
            students3 as ref_8
          where ref_8.student_id4 &
-- 356426808
 (select ttt from students3)
              ) as subq_3
      on (subq_1.c1 = subq_3.c3 )
  where (((1=1)) 
      and ((null /
-- 1875335928
 subq_3.c2) 
        or ((subq_3.c4 !=
-- 1957747793
 subq_1.c6) 
          and ((subq_1.c6 <
-- 1398295499
 subq_3.c0) 
            and (ref_7.xxxxxxxx >=
-- 364319529
 subq_1.c13))))) 
    or (VALUES
-- 146266066
(
        subq_1.c4) %
-- 805750846
 subq_1.c10)
