WITH 
jennifer_0 AS (select  
    LOAD_FILE
-- 125486319
(
      case when EXISTS (
          select  
              ref_2.student_id as c0, 
              ref_0.student_id as c1, 
              ref_0.student_id3 as c2, 
              ref_0.student_id2 as c3, 
              ref_2.student_id as c4, 
              ref_1.ttt as c5, 
              ref_2.student_id as c6
            from 
              students3 as ref_1
                left join students as ref_2
                on (ref_1.xxxxxxxx MOD
-- 1981451587
 ref_1.ttt)
            where (EXISTS (
                select  
                    ref_3.student_id2 as c0
                  from 
                    students as ref_3
                  where (1=1))) 
              or (((19 is NULL) 
                  and ((ref_1.xxxxxxxx &&
-- 145847749
 ref_1.xxxxxxxx) 
                    and (ref_1.xxxxxxxx <>
-- 627001852
 ref_1.xxxxxxxx))) 
                and (ref_2.student_id /
-- 721842339
 ref_1.xxxxxxxx))) then case when ((1=1)) 
            or (((null XOR
-- 283104774
 (select xxxxxxxx from students3)
                    ) 
                or (ref_0.student_id XOR
-- 1348408099
 null)) 
              or ((1=1))) then (select ttt from students3)
             else (select ttt from students3)
             end
           else case when ((1=1)) 
            or (((null XOR
-- 283104774
 (select xxxxxxxx from students3)
                    ) 
                or (ref_0.student_id XOR
-- 1348408099
 null)) 
              or ((1=1))) then (select ttt from students3)
             else (select ttt from students3)
             end
           end
        ) as c0
  from 
    students as ref_0
  where ref_0.student_id3 >=
-- 127011757
 ref_0.student_id3), 

jennifer_1 AS (select  
    ref_4.student_id2 as c0, 
    ref_6.student_id2 as c1, 
    ref_4.student_id as c2, 
    ref_4.student_id3 as c3, 
    ref_6.student_id as c4, 
    ref_4.student_id as c5
  from 
    students as ref_4
        left join students3 as ref_5
          inner join students as ref_6
          on (58 >
-- 1170243543
 ref_5.ttt)
        on (ref_4.student_id3 = ref_5.student_id4 )
      inner join (select  
            ref_7.student_id as c0, 
            ref_7.student_id2 as c1, 
            ref_8.xxxxxxxx as c2, 
            ref_8.ttt as c3
          from 
            students as ref_7
              inner join students3 as ref_8
              on (((ref_8.xxxxxxxx LIKE
-- 812135661
 ref_7.student_id) 
                    or ((1<>1))) 
                  or (ref_8.ttt &
-- 1549488788
 ref_8.xxxxxxxx))
          where (1<>1)) as subq_0
      on (ref_4.student_id = subq_0.c0 )
  where EXISTS (
    select  
        ref_4.student_id2 as c0
      from 
        students as ref_9
          right join students as ref_10
          on (ref_9.student_id >=
-- 1803703534
 subq_0.c3)
      where ref_5.ttt >=
-- 1904545986
 ref_5.ttt))
select  
    subq_1.c0 as c0, 
    subq_1.c1 as c1, 
    (select student_id2 from students)
       as c2, 
    subq_1.c0 as c3, 
    subq_1.c1 as c4, 
    subq_1.c1 as c5
  from 
    (select  
          ref_12.student_id2 as c0, 
          ref_15.c0 as c1
        from 
          jennifer_0 as ref_11
                inner join students as ref_12
                on ((1=1))
              right join jennifer_1 as ref_13
                inner join students as ref_14
                  left join jennifer_0 as ref_15
                  on (null ^
-- 1997343155
 ref_14.student_id3)
                on (ref_13.c0 = ref_14.student_id )
              on (ref_14.student_id =
-- 250799163
 ref_11.c0)
            inner join jennifer_1 as ref_16
            on (ref_14.student_id = ref_16.c0 )
        where EXISTS (
          select  
              ref_15.c0 as c0, 
              ref_13.c3 as c1, 
              ref_12.student_id as c2, 
              ref_14.student_id2 as c3, 
              ref_16.c3 as c4, 
              ref_13.c3 as c5, 
              ref_17.student_id2 as c6, 
              ref_11.c0 as c7
            from 
              students as ref_17
            where (ref_14.student_id2 is not NULL) 
              or (EXISTS (
                select  
                    ref_17.student_id as c0, 
                    ref_12.student_id2 as c1, 
                    (select student_id from students)
                       as c2, 
                    ref_18.ttt as c3, 
                    ref_18.student_id4 as c4
                  from 
                    students3 as ref_18
                  where ((1=1)) 
                    and (ref_15.c0 XOR
-- 1215817075
 ref_14.student_id2))))) as subq_1
  where subq_1.c1 MOD
-- 2145683577
 VALUES
-- 1365626302
(
      subq_1.c1)
