select  
  ref_0.student_id2 as c0, 
  MAKE_SET
-- 1926231109
(
    ref_6.xxxxxxxx,
    ref_3.ttt) as c1, 
  ref_5.student_id2 as c2, 
  (select student_id3 from students)
     as c3, 
  subq_0.c7 as c4, 
  ref_0.student_id3 as c5, 
  case when subq_0.c1 >=
-- 1329132133
 ref_0.student_id3 then subq_0.c1 else subq_0.c1 end
     as c6
from 
  students as ref_0
        left join (select  
              ref_1.student_id2 as c0, 
              ref_1.student_id3 as c1, 
              ref_1.student_id2 as c2, 
              ref_1.student_id3 as c3, 
              ref_1.student_id3 as c4, 
              ref_1.student_id as c5, 
              ref_1.student_id as c6, 
              ref_1.student_id2 as c7, 
              ref_1.student_id2 as c8, 
              ref_1.student_id2 as c9
            from 
              students as ref_1
            where ((1<>1)) 
              or ((ref_1.student_id3 is NULL) 
                and (ref_1.student_id2 *
-- 1231192379
 ref_1.student_id3))) as subq_0
        on (subq_0.c4 &
-- 752392754
 subq_0.c1)
      inner join (select  
            ref_2.student_id as c0, 
            ref_2.student_id as c1
          from 
            students as ref_2
          where ref_2.student_id3 is not NULL) as subq_1
      on (subq_1.c1 is not NULL)
    inner join students3 as ref_3
          right join students as ref_4
          on ((ref_4.student_id LIKE
-- 2416949
 ref_4.student_id2) 
              and (((1<>1)) 
                or ((1=1))))
        right join students as ref_5
        on (ref_4.student_id3 = ref_5.student_id )
      inner join students3 as ref_6
      on (ref_5.student_id2 = ref_6.student_id4 )
    on ((ref_6.xxxxxxxx <=
-- 2113903881
 subq_0.c1) 
        or (((1=1)) 
          or (subq_0.c7 =
-- 846811127
 ref_3.ttt)))
where (greatest
-- 1689672155
(
      ref_3.ttt,
      ref_3.xxxxxxxx) LIKE
-- 733053144
 case when ref_6.student_id4 <
-- 722308542
 SUBDATE
-- 1609372147
(
          null,
          ref_6.xxxxxxxx) then ref_3.ttt else ref_3.ttt end
      ) 
  or (ref_3.ttt !=
-- 1957747793
 VALUES
-- 1822101665
(
      ref_6.xxxxxxxx))