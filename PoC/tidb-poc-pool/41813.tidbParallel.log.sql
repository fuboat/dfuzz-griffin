select  
  case when JSON_KEYS
-- 701062795
(
        (select ttt from students3)
          ,
        ref_0.ttt) /
-- 1139901474
 ref_0.xxxxxxxx then case when ref_0.ttt !=
-- 1804289383
 ref_0.ttt then ref_0.ttt else ref_0.ttt end
       else case when ref_0.ttt !=
-- 1804289383
 ref_0.ttt then ref_0.ttt else ref_0.ttt end
       end
     as c0, 
  subq_1.c4 as c1
from 
  students3 as ref_0
          left join students as ref_1
          on (ref_0.student_id4 OR
-- 104152274
 ref_1.student_id)
        right join (select  
              ref_2.student_id2 as c0, 
              (select student_id3 from students)
                 as c1
            from 
              students as ref_2
            where null LIKE
-- 400000569
 null) as subq_0
        on (ref_0.ttt %
-- 608413784
 ref_0.xxxxxxxx)
      right join students3 as ref_3
      on (case when ((subq_0.c0 =
-- 1756915667
 ref_3.ttt) 
                and (ref_0.xxxxxxxx >=
-- 484238046
 ref_0.student_id4)) 
              and ((1=1)) then ref_0.ttt else ref_0.ttt end
             <>
-- 937370163
 ref_0.ttt)
    inner join (select  
          ref_7.student_id2 as c0, 
          ref_7.student_id3 as c1, 
          ref_6.xxxxxxxx as c2, 
          ref_7.student_id3 as c3, 
          SHA2
-- 1452573032
(
            ref_6.ttt,
            ref_6.ttt) as c4, 
          ref_6.student_id4 as c5, 
          ref_4.student_id2 as c6, 
          ref_4.student_id3 as c7, 
          ref_5.student_id as c8, 
          ref_4.student_id2 as c9
        from 
          students as ref_4
              inner join students as ref_5
                right join students3 as ref_6
                on ((1=1))
              on (ref_6.ttt <>
-- 937370163
 ref_6.ttt)
            inner join students as ref_7
            on ((EXISTS (
                  select  
                      ref_5.student_id3 as c0, 
                      ref_6.student_id4 as c1, 
                      ref_4.student_id2 as c2, 
                      ref_6.student_id4 as c3
                    from 
                      students3 as ref_8
                    where ref_8.student_id4 <
-- 1272469786
 ref_8.student_id4)) 
                and ((ref_5.student_id2 is NULL) 
                  and ((1<>1))))
        where ref_6.xxxxxxxx XOR
-- 1675518157
 ref_6.ttt) as subq_1
    on (VALUES
-- 1675439379
(
          ref_0.xxxxxxxx) |
-- 435889744
 subq_1.c3)
where ((EXISTS (
      select  
          ref_9.student_id as c0
        from 
          students as ref_9
            inner join students as ref_10
            on (subq_1.c2 =
-- 1635905385
 ref_0.xxxxxxxx)
        where ((ref_3.xxxxxxxx OR
-- 2137100237
 ref_3.xxxxxxxx) 
            and (((1<>1)) 
              and ((1<>1)))) 
          and ((EXISTS (
              select  
                  ref_10.student_id2 as c0, 
                  ref_3.student_id4 as c1, 
                  ref_3.xxxxxxxx as c2, 
                  subq_1.c9 as c3
                from 
                  students3 as ref_11
                where EXISTS (
                  select distinct 
                      ref_3.xxxxxxxx as c0, 
                      subq_0.c0 as c1, 
                      ref_9.student_id2 as c2, 
                      ref_3.student_id4 as c3
                    from 
                      students as ref_12
                    where subq_1.c2 >=
-- 212251746
 ref_3.ttt))) 
            or (ref_0.xxxxxxxx is not NULL)))) 
    or (subq_1.c8 !=
-- 35005211
 ref_0.xxxxxxxx)) 
  and (ref_3.ttt *
-- 1713258270
 subq_0.c1)