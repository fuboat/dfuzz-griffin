select  
  subq_1.c1 as c0, 
  subq_0.c0 as c1, 
  (select student_id3 from students)
     as c2, 
  (select xxxxxxxx from students3)
     as c3, 
  (select student_id from students)
     as c4, 
  subq_0.c0 as c5
from 
  (select  
          ref_4.student_id3 as c0
        from 
          students3 as ref_0
                inner join students as ref_1
                on (ref_1.student_id3 >=
-- 1412609598
 ref_0.ttt)
              left join students as ref_2
              on (EXISTS (
                  select  
                      ref_3.student_id3 as c0
                    from 
                      students as ref_3
                    where ((ref_0.ttt LIKE
-- 842217685
 ref_0.xxxxxxxx) 
                        and (ref_3.student_id MOD
-- 700975927
 ref_0.ttt)) 
                      and ((1<>1))))
            left join students as ref_4
            on (((select ttt from students3)
                     |
-- 1005555898
 ref_0.xxxxxxxx) 
                and ((1=1)))
        where ref_4.student_id &&
-- 1464860959
 ref_0.xxxxxxxx) as subq_0
    left join (select  
          ref_5.student_id2 as c0, 
          ref_5.student_id2 as c1, 
          ref_5.student_id as c2, 
          91 as c3, 
          ref_5.student_id3 as c4, 
          ref_5.student_id2 as c5, 
          LOCATE
-- 1769989605
(
            (select xxxxxxxx from students3)
              ,
            null) as c6
        from 
          students as ref_5
        where ref_5.student_id3 <>
-- 1581908968
 nullif(null,
            (select xxxxxxxx from students3)
              )) as subq_1
    on (subq_0.c0 = subq_1.c0 )
where subq_1.c6 *
-- 968961127
 case when VALUES
-- 1774706704
(
        subq_1.c6) =
-- 1406067367
 mod
-- 1053073625
(
        null,
        (select xxxxxxxx from students3)
          ) then subq_1.c6 else subq_1.c6 end
    