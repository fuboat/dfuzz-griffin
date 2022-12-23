select  
  subq_0.c4 as c0, 
  coalesce(subq_1.c1,
    subq_0.c20) as c1, 
  ref_4.xxxxxxxx as c2, 
  subq_0.c7 as c3, 
  (select ttt from students3)
     as c4, 
  subq_2.c1 as c5, 
  subq_1.c0 as c6, 
  ref_4.student_id4 as c7
from 
  (select  
            ref_0.student_id4 as c0, 
            ref_0.xxxxxxxx as c1, 
            ref_0.student_id4 as c2, 
            ref_0.student_id4 as c3, 
            ref_0.ttt as c4, 
            ref_0.xxxxxxxx as c5, 
            ref_0.xxxxxxxx as c6, 
            ref_0.student_id4 as c7, 
            ref_0.student_id4 as c8, 
            ref_0.student_id4 as c9, 
            ref_0.student_id4 as c10, 
            ref_0.ttt as c11, 
            ref_0.ttt as c12, 
            ref_0.student_id4 as c13, 
            (select student_id4 from students3)
               as c14, 
            ref_0.xxxxxxxx as c15, 
            ref_0.ttt as c16, 
            ref_0.xxxxxxxx as c17, 
            ref_0.ttt as c18, 
            ref_0.xxxxxxxx as c19, 
            ref_0.student_id4 as c20
          from 
            students3 as ref_0
          where EXISTS (
            select  
                ref_0.ttt as c0, 
                ref_0.ttt as c1, 
                (select student_id3 from students)
                   as c2
              from 
                students3 as ref_1
                  inner join students as ref_2
                  on (ref_0.student_id4 is not NULL)
              where (EXISTS (
                  select  
                      ref_0.student_id4 as c0, 
                      ref_0.xxxxxxxx as c1, 
                      ref_1.xxxxxxxx as c2, 
                      ref_0.ttt as c3
                    from 
                      students as ref_3
                    where ref_3.student_id2 &
-- 1411549676
 ref_1.xxxxxxxx)) 
                and (ref_1.ttt /
-- 1244316437
 ref_2.student_id3))) as subq_0
      left join students3 as ref_4
        inner join (select  
              ref_5.student_id3 as c0, 
              ref_5.student_id3 as c1
            from 
              students as ref_5
            where (1<>1)) as subq_1
        on (ref_4.student_id4 = subq_1.c0 )
      on (subq_0.c0 = subq_1.c0 )
    inner join (select distinct 
          ref_6.student_id2 as c0, 
          ref_6.student_id as c1, 
          ref_6.student_id2 as c2, 
          ref_6.student_id3 as c3
        from 
          students as ref_6
        where ref_6.student_id3 is NULL) as subq_2
    on (ref_4.ttt !=
-- 596516649
 VALUES
-- 1675439379
(
          subq_0.c3))
where LOCATE
-- 775496414
(
    case when subq_0.c12 &&
-- 959997301
 subq_0.c13 then subq_1.c1 else subq_1.c1 end
      ,
    (select xxxxxxxx from students3)
      ) %
-- 572660336
 coalesce(55,
    subq_0.c7)