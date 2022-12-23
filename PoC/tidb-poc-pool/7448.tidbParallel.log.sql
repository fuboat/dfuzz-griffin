select  
  subq_0.c1 as c0, 
  (select student_id from students)
     as c1, 
  IS_UUID
-- 1687872805
(
    null) as c2, 
  subq_1.c1 as c3, 
  subq_0.c0 as c4, 
  subq_1.c0 as c5, 
  subq_0.c1 as c6
from 
  (select  
          ref_2.student_id as c0, 
          ref_1.student_id2 as c1, 
          ref_2.student_id3 as c2
        from 
          students3 as ref_0
                inner join students as ref_1
                on (ref_1.student_id2 <=
-- 2067598095
 ref_0.xxxxxxxx)
              right join students as ref_2
              on (EXISTS (
                  select  
                      ref_3.student_id2 as c0, 
                      ref_1.student_id2 as c1, 
                      (select ttt from students3)
                         as c2, 
                      ref_2.student_id as c3, 
                      ref_3.student_id2 as c4, 
                      ref_3.student_id3 as c5
                    from 
                      students as ref_3
                    where ((ref_0.xxxxxxxx is not NULL) 
                        and ((1<>1))) 
                      and (ref_0.ttt <=
-- 1045862310
 null)))
            right join students3 as ref_4
            on (ref_4.ttt MOD
-- 990608995
 ref_0.xxxxxxxx)
        where ref_4.xxxxxxxx /
-- 690111448
 ref_4.ttt) as subq_0
    right join (select  
          ref_5.student_id3 as c0, 
          ref_5.student_id2 as c1
        from 
          students as ref_5
        where EXISTS (
          select  
              ref_5.student_id as c0, 
              ref_5.student_id as c1, 
              ref_6.xxxxxxxx as c2, 
              ref_5.student_id2 as c3, 
              ref_6.ttt as c4, 
              ref_5.student_id2 as c5, 
              ref_6.xxxxxxxx as c6, 
              ref_5.student_id3 as c7, 
              ref_6.xxxxxxxx as c8, 
              ref_5.student_id2 as c9, 
              ref_5.student_id2 as c10, 
              ref_6.student_id4 as c11, 
              ref_6.xxxxxxxx as c12
            from 
              students3 as ref_6
            where ref_5.student_id3 is not NULL)) as subq_1
    on (subq_0.c1 = subq_1.c0 )
where nullif(case when case when subq_1.c1 *
-- 1972451449
 (select student_id from students)
               then coalesce((select ttt from students3)
              ,
            (select ttt from students3)
              ) else coalesce((select ttt from students3)
              ,
            (select ttt from students3)
              ) end
           /
-- 1148830593
 subq_0.c1 then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      ,
    nullif(HEX
-- 364704939
(
        case when ((select xxxxxxxx from students3)
                 =
-- 2009589844
 subq_1.c0) 
            and ((null &
-- 875717581
 subq_1.c1) 
              or (null <=
-- 1485039129
 subq_0.c0)) then null else null end
          ),
      case when EXISTS (
          select  
              subq_0.c2 as c0, 
              subq_1.c1 as c1, 
              subq_0.c1 as c2, 
              subq_0.c0 as c3, 
              subq_0.c1 as c4, 
              subq_1.c1 as c5
            from 
              students3 as ref_7
            where (1=1)) then VALUES
-- 1961205062
(
          subq_0.c2) else VALUES
-- 1961205062
(
          subq_0.c2) end
        )) >
-- 1882322541
 IFNULL
-- 785446847
(
    subq_1.c1,
    null)