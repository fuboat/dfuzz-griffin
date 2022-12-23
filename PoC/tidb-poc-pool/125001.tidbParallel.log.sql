select  
  42 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3
from 
  (select  
        ref_3.student_id3 as c0
      from 
        students3 as ref_0
            inner join students as ref_1
              left join students as ref_2
              on (ref_2.student_id3 LIKE
-- 1812282134
 ref_2.student_id3)
            on (ref_1.student_id2 LIKE
-- 1812282134
 ref_2.student_id2)
          left join students as ref_3
          on (ref_0.ttt AND
-- 624549797
 ref_0.xxxxxxxx)
      where ((ref_1.student_id2 >=
-- 1737518944
 null) 
          and (ref_0.xxxxxxxx <
-- 722308542
 ref_2.student_id3)) 
        or ((1<>1))) as subq_0
where EXISTS (
  select  
      ref_4.student_id as c0, 
      coalesce(case when ref_5.xxxxxxxx ^
-- 802205057
 ref_4.student_id2 then ref_6.student_id4 else ref_6.student_id4 end
          ,
        subq_1.c0) as c1, 
      subq_1.c6 as c2
    from 
      students as ref_4
          right join students3 as ref_5
            right join students3 as ref_6
            on (ref_5.xxxxxxxx *
-- 1911165193
 ref_5.student_id4)
          on ((ref_5.ttt OR
-- 1877565100
 ref_6.student_id4) 
              or (ref_4.student_id3 AND
-- 474613996
 ref_6.xxxxxxxx))
        inner join (select  
              ref_7.student_id as c0, 
              ref_7.student_id as c1, 
              (select ttt from students3)
                 as c2, 
              80 as c3, 
              95 as c4, 
              subq_0.c0 as c5, 
              subq_0.c0 as c6, 
              ref_7.student_id as c7, 
              ref_7.student_id as c8, 
              subq_0.c0 as c9, 
              subq_0.c0 as c10
            from 
              students as ref_7
            where ref_7.student_id2 is not NULL) as subq_1
        on ((ref_5.ttt ||
-- 1344593499
 ref_5.ttt) 
            or (ref_6.xxxxxxxx >=
-- 1277849958
 ref_6.ttt))
    where subq_1.c5 >
-- 700108581
 VALUES
-- 336428585
(
        ref_5.xxxxxxxx))